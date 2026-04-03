// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DrinkStruct extends FFFirebaseStruct {
  DrinkStruct({
    List<String>? drink,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _drink = drink,
        super(firestoreUtilData);

  // "drink" field.
  List<String>? _drink;
  List<String> get drink => _drink ?? const [];
  set drink(List<String>? val) => _drink = val;

  void updateDrink(Function(List<String>) updateFn) {
    updateFn(_drink ??= []);
  }

  bool hasDrink() => _drink != null;

  static DrinkStruct fromMap(Map<String, dynamic> data) => DrinkStruct(
        drink: getDataList(data['drink']),
      );

  static DrinkStruct? maybeFromMap(dynamic data) =>
      data is Map ? DrinkStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'drink': _drink,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'drink': serializeParam(
          _drink,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static DrinkStruct fromSerializableMap(Map<String, dynamic> data) =>
      DrinkStruct(
        drink: deserializeParam<String>(
          data['drink'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'DrinkStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is DrinkStruct && listEquality.equals(drink, other.drink);
  }

  @override
  int get hashCode => const ListEquality().hash([drink]);
}

DrinkStruct createDrinkStruct({
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DrinkStruct(
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DrinkStruct? updateDrinkStruct(
  DrinkStruct? drinkStruct, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    drinkStruct
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDrinkStructData(
  Map<String, dynamic> firestoreData,
  DrinkStruct? drinkStruct,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (drinkStruct == null) {
    return;
  }
  if (drinkStruct.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && drinkStruct.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final drinkStructData = getDrinkFirestoreData(drinkStruct, forFieldValue);
  final nestedData =
      drinkStructData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = drinkStruct.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDrinkFirestoreData(
  DrinkStruct? drinkStruct, [
  bool forFieldValue = false,
]) {
  if (drinkStruct == null) {
    return {};
  }
  final firestoreData = mapToFirestore(drinkStruct.toMap());

  // Add any Firestore field values
  mapToFirestore(drinkStruct.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDrinkListFirestoreData(
  List<DrinkStruct>? drinkStructs,
) =>
    drinkStructs?.map((e) => getDrinkFirestoreData(e, true)).toList() ?? [];
