// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BackupsStruct extends FFFirebaseStruct {
  BackupsStruct({
    List<String>? laughlines,
    List<String>? story,
    List<String>? burn,
    List<String>? xxx,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _laughlines = laughlines,
        _story = story,
        _burn = burn,
        _xxx = xxx,
        super(firestoreUtilData);

  // "laughlines" field.
  List<String>? _laughlines;
  List<String> get laughlines => _laughlines ?? const [];
  set laughlines(List<String>? val) => _laughlines = val;

  void updateLaughlines(Function(List<String>) updateFn) {
    updateFn(_laughlines ??= []);
  }

  bool hasLaughlines() => _laughlines != null;

  // "story" field.
  List<String>? _story;
  List<String> get story => _story ?? const [];
  set story(List<String>? val) => _story = val;

  void updateStory(Function(List<String>) updateFn) {
    updateFn(_story ??= []);
  }

  bool hasStory() => _story != null;

  // "burn" field.
  List<String>? _burn;
  List<String> get burn => _burn ?? const [];
  set burn(List<String>? val) => _burn = val;

  void updateBurn(Function(List<String>) updateFn) {
    updateFn(_burn ??= []);
  }

  bool hasBurn() => _burn != null;

  // "xxx" field.
  List<String>? _xxx;
  List<String> get xxx => _xxx ?? const [];
  set xxx(List<String>? val) => _xxx = val;

  void updateXxx(Function(List<String>) updateFn) {
    updateFn(_xxx ??= []);
  }

  bool hasXxx() => _xxx != null;

  static BackupsStruct fromMap(Map<String, dynamic> data) => BackupsStruct(
        laughlines: getDataList(data['laughlines']),
        story: getDataList(data['story']),
        burn: getDataList(data['burn']),
        xxx: getDataList(data['xxx']),
      );

  static BackupsStruct? maybeFromMap(dynamic data) =>
      data is Map ? BackupsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'laughlines': _laughlines,
        'story': _story,
        'burn': _burn,
        'xxx': _xxx,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'laughlines': serializeParam(
          _laughlines,
          ParamType.String,
          isList: true,
        ),
        'story': serializeParam(
          _story,
          ParamType.String,
          isList: true,
        ),
        'burn': serializeParam(
          _burn,
          ParamType.String,
          isList: true,
        ),
        'xxx': serializeParam(
          _xxx,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static BackupsStruct fromSerializableMap(Map<String, dynamic> data) =>
      BackupsStruct(
        laughlines: deserializeParam<String>(
          data['laughlines'],
          ParamType.String,
          true,
        ),
        story: deserializeParam<String>(
          data['story'],
          ParamType.String,
          true,
        ),
        burn: deserializeParam<String>(
          data['burn'],
          ParamType.String,
          true,
        ),
        xxx: deserializeParam<String>(
          data['xxx'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'BackupsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is BackupsStruct &&
        listEquality.equals(laughlines, other.laughlines) &&
        listEquality.equals(story, other.story) &&
        listEquality.equals(burn, other.burn) &&
        listEquality.equals(xxx, other.xxx);
  }

  @override
  int get hashCode => const ListEquality().hash([laughlines, story, burn, xxx]);
}

BackupsStruct createBackupsStruct({
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BackupsStruct(
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BackupsStruct? updateBackupsStruct(
  BackupsStruct? backups, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    backups
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBackupsStructData(
  Map<String, dynamic> firestoreData,
  BackupsStruct? backups,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (backups == null) {
    return;
  }
  if (backups.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && backups.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final backupsData = getBackupsFirestoreData(backups, forFieldValue);
  final nestedData = backupsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = backups.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBackupsFirestoreData(
  BackupsStruct? backups, [
  bool forFieldValue = false,
]) {
  if (backups == null) {
    return {};
  }
  final firestoreData = mapToFirestore(backups.toMap());

  // Add any Firestore field values
  mapToFirestore(backups.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBackupsListFirestoreData(
  List<BackupsStruct>? backupss,
) =>
    backupss?.map((e) => getBackupsFirestoreData(e, true)).toList() ?? [];
