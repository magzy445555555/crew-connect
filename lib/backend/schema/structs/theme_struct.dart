// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ThemeStruct extends FFFirebaseStruct {
  ThemeStruct({
    List<String>? list,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _list = list,
        super(firestoreUtilData);

  // "list" field.
  List<String>? _list;
  List<String> get list => _list ?? const [];
  set list(List<String>? val) => _list = val;

  void updateList(Function(List<String>) updateFn) {
    updateFn(_list ??= []);
  }

  bool hasList() => _list != null;

  static ThemeStruct fromMap(Map<String, dynamic> data) => ThemeStruct(
        list: getDataList(data['list']),
      );

  static ThemeStruct? maybeFromMap(dynamic data) =>
      data is Map ? ThemeStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'list': _list,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'list': serializeParam(
          _list,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static ThemeStruct fromSerializableMap(Map<String, dynamic> data) =>
      ThemeStruct(
        list: deserializeParam<String>(
          data['list'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'ThemeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ThemeStruct && listEquality.equals(list, other.list);
  }

  @override
  int get hashCode => const ListEquality().hash([list]);
}

ThemeStruct createThemeStruct({
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ThemeStruct(
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ThemeStruct? updateThemeStruct(
  ThemeStruct? theme, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    theme
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addThemeStructData(
  Map<String, dynamic> firestoreData,
  ThemeStruct? theme,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (theme == null) {
    return;
  }
  if (theme.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && theme.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final themeData = getThemeFirestoreData(theme, forFieldValue);
  final nestedData = themeData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = theme.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getThemeFirestoreData(
  ThemeStruct? theme, [
  bool forFieldValue = false,
]) {
  if (theme == null) {
    return {};
  }
  final firestoreData = mapToFirestore(theme.toMap());

  // Add any Firestore field values
  mapToFirestore(theme.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getThemeListFirestoreData(
  List<ThemeStruct>? themes,
) =>
    themes?.map((e) => getThemeFirestoreData(e, true)).toList() ?? [];
