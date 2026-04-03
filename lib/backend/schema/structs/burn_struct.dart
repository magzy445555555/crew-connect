// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BurnStruct extends FFFirebaseStruct {
  BurnStruct({
    List<String>? c1,
    List<String>? c2,
    List<String>? c3,
    List<String>? c4,
    List<String>? c5,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _c1 = c1,
        _c2 = c2,
        _c3 = c3,
        _c4 = c4,
        _c5 = c5,
        super(firestoreUtilData);

  // "c1" field.
  List<String>? _c1;
  List<String> get c1 => _c1 ?? const [];
  set c1(List<String>? val) => _c1 = val;

  void updateC1(Function(List<String>) updateFn) {
    updateFn(_c1 ??= []);
  }

  bool hasC1() => _c1 != null;

  // "c2" field.
  List<String>? _c2;
  List<String> get c2 => _c2 ?? const [];
  set c2(List<String>? val) => _c2 = val;

  void updateC2(Function(List<String>) updateFn) {
    updateFn(_c2 ??= []);
  }

  bool hasC2() => _c2 != null;

  // "c3" field.
  List<String>? _c3;
  List<String> get c3 => _c3 ?? const [];
  set c3(List<String>? val) => _c3 = val;

  void updateC3(Function(List<String>) updateFn) {
    updateFn(_c3 ??= []);
  }

  bool hasC3() => _c3 != null;

  // "c4" field.
  List<String>? _c4;
  List<String> get c4 => _c4 ?? const [];
  set c4(List<String>? val) => _c4 = val;

  void updateC4(Function(List<String>) updateFn) {
    updateFn(_c4 ??= []);
  }

  bool hasC4() => _c4 != null;

  // "c5" field.
  List<String>? _c5;
  List<String> get c5 => _c5 ?? const [];
  set c5(List<String>? val) => _c5 = val;

  void updateC5(Function(List<String>) updateFn) {
    updateFn(_c5 ??= []);
  }

  bool hasC5() => _c5 != null;

  static BurnStruct fromMap(Map<String, dynamic> data) => BurnStruct(
        c1: getDataList(data['c1']),
        c2: getDataList(data['c2']),
        c3: getDataList(data['c3']),
        c4: getDataList(data['c4']),
        c5: getDataList(data['c5']),
      );

  static BurnStruct? maybeFromMap(dynamic data) =>
      data is Map ? BurnStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'c1': _c1,
        'c2': _c2,
        'c3': _c3,
        'c4': _c4,
        'c5': _c5,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'c1': serializeParam(
          _c1,
          ParamType.String,
          isList: true,
        ),
        'c2': serializeParam(
          _c2,
          ParamType.String,
          isList: true,
        ),
        'c3': serializeParam(
          _c3,
          ParamType.String,
          isList: true,
        ),
        'c4': serializeParam(
          _c4,
          ParamType.String,
          isList: true,
        ),
        'c5': serializeParam(
          _c5,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static BurnStruct fromSerializableMap(Map<String, dynamic> data) =>
      BurnStruct(
        c1: deserializeParam<String>(
          data['c1'],
          ParamType.String,
          true,
        ),
        c2: deserializeParam<String>(
          data['c2'],
          ParamType.String,
          true,
        ),
        c3: deserializeParam<String>(
          data['c3'],
          ParamType.String,
          true,
        ),
        c4: deserializeParam<String>(
          data['c4'],
          ParamType.String,
          true,
        ),
        c5: deserializeParam<String>(
          data['c5'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'BurnStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is BurnStruct &&
        listEquality.equals(c1, other.c1) &&
        listEquality.equals(c2, other.c2) &&
        listEquality.equals(c3, other.c3) &&
        listEquality.equals(c4, other.c4) &&
        listEquality.equals(c5, other.c5);
  }

  @override
  int get hashCode => const ListEquality().hash([c1, c2, c3, c4, c5]);
}

BurnStruct createBurnStruct({
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BurnStruct(
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BurnStruct? updateBurnStruct(
  BurnStruct? burn, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    burn
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBurnStructData(
  Map<String, dynamic> firestoreData,
  BurnStruct? burn,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (burn == null) {
    return;
  }
  if (burn.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && burn.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final burnData = getBurnFirestoreData(burn, forFieldValue);
  final nestedData = burnData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = burn.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBurnFirestoreData(
  BurnStruct? burn, [
  bool forFieldValue = false,
]) {
  if (burn == null) {
    return {};
  }
  final firestoreData = mapToFirestore(burn.toMap());

  // Add any Firestore field values
  mapToFirestore(burn.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBurnListFirestoreData(
  List<BurnStruct>? burns,
) =>
    burns?.map((e) => getBurnFirestoreData(e, true)).toList() ?? [];
