// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class XxxoptionStruct extends FFFirebaseStruct {
  XxxoptionStruct({
    List<String>? option,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _option = option,
        super(firestoreUtilData);

  // "option" field.
  List<String>? _option;
  List<String> get option => _option ?? const [];
  set option(List<String>? val) => _option = val;

  void updateOption(Function(List<String>) updateFn) {
    updateFn(_option ??= []);
  }

  bool hasOption() => _option != null;

  static XxxoptionStruct fromMap(Map<String, dynamic> data) => XxxoptionStruct(
        option: getDataList(data['option']),
      );

  static XxxoptionStruct? maybeFromMap(dynamic data) => data is Map
      ? XxxoptionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'option': _option,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'option': serializeParam(
          _option,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static XxxoptionStruct fromSerializableMap(Map<String, dynamic> data) =>
      XxxoptionStruct(
        option: deserializeParam<String>(
          data['option'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'XxxoptionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is XxxoptionStruct &&
        listEquality.equals(option, other.option);
  }

  @override
  int get hashCode => const ListEquality().hash([option]);
}

XxxoptionStruct createXxxoptionStruct({
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    XxxoptionStruct(
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

XxxoptionStruct? updateXxxoptionStruct(
  XxxoptionStruct? xxxoption, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    xxxoption
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addXxxoptionStructData(
  Map<String, dynamic> firestoreData,
  XxxoptionStruct? xxxoption,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (xxxoption == null) {
    return;
  }
  if (xxxoption.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && xxxoption.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final xxxoptionData = getXxxoptionFirestoreData(xxxoption, forFieldValue);
  final nestedData = xxxoptionData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = xxxoption.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getXxxoptionFirestoreData(
  XxxoptionStruct? xxxoption, [
  bool forFieldValue = false,
]) {
  if (xxxoption == null) {
    return {};
  }
  final firestoreData = mapToFirestore(xxxoption.toMap());

  // Add any Firestore field values
  mapToFirestore(xxxoption.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getXxxoptionListFirestoreData(
  List<XxxoptionStruct>? xxxoptions,
) =>
    xxxoptions?.map((e) => getXxxoptionFirestoreData(e, true)).toList() ?? [];
