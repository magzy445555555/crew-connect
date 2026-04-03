// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AichatStruct extends FFFirebaseStruct {
  AichatStruct({
    String? message,
    Role? role,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _message = message,
        _role = role,
        super(firestoreUtilData);

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  set message(String? val) => _message = val;

  bool hasMessage() => _message != null;

  // "role" field.
  Role? _role;
  Role? get role => _role;
  set role(Role? val) => _role = val;

  bool hasRole() => _role != null;

  static AichatStruct fromMap(Map<String, dynamic> data) => AichatStruct(
        message: data['message'] as String?,
        role: data['role'] is Role
            ? data['role']
            : deserializeEnum<Role>(data['role']),
      );

  static AichatStruct? maybeFromMap(dynamic data) =>
      data is Map ? AichatStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'message': _message,
        'role': _role?.serialize(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'message': serializeParam(
          _message,
          ParamType.String,
        ),
        'role': serializeParam(
          _role,
          ParamType.Enum,
        ),
      }.withoutNulls;

  static AichatStruct fromSerializableMap(Map<String, dynamic> data) =>
      AichatStruct(
        message: deserializeParam(
          data['message'],
          ParamType.String,
          false,
        ),
        role: deserializeParam<Role>(
          data['role'],
          ParamType.Enum,
          false,
        ),
      );

  @override
  String toString() => 'AichatStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AichatStruct &&
        message == other.message &&
        role == other.role;
  }

  @override
  int get hashCode => const ListEquality().hash([message, role]);
}

AichatStruct createAichatStruct({
  String? message,
  Role? role,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    AichatStruct(
      message: message,
      role: role,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

AichatStruct? updateAichatStruct(
  AichatStruct? aichat, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    aichat
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addAichatStructData(
  Map<String, dynamic> firestoreData,
  AichatStruct? aichat,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (aichat == null) {
    return;
  }
  if (aichat.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && aichat.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final aichatData = getAichatFirestoreData(aichat, forFieldValue);
  final nestedData = aichatData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = aichat.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getAichatFirestoreData(
  AichatStruct? aichat, [
  bool forFieldValue = false,
]) {
  if (aichat == null) {
    return {};
  }
  final firestoreData = mapToFirestore(aichat.toMap());

  // Add any Firestore field values
  mapToFirestore(aichat.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getAichatListFirestoreData(
  List<AichatStruct>? aichats,
) =>
    aichats?.map((e) => getAichatFirestoreData(e, true)).toList() ?? [];
