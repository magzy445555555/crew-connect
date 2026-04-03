// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class GrouprequestStruct extends FFFirebaseStruct {
  GrouprequestStruct({
    DocumentReference? group,
    DateTime? date,
    bool? accepted,
    DocumentReference? createdby,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _group = group,
        _date = date,
        _accepted = accepted,
        _createdby = createdby,
        super(firestoreUtilData);

  // "group" field.
  DocumentReference? _group;
  DocumentReference? get group => _group;
  set group(DocumentReference? val) => _group = val;

  bool hasGroup() => _group != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  // "accepted" field.
  bool? _accepted;
  bool get accepted => _accepted ?? false;
  set accepted(bool? val) => _accepted = val;

  bool hasAccepted() => _accepted != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  set createdby(DocumentReference? val) => _createdby = val;

  bool hasCreatedby() => _createdby != null;

  static GrouprequestStruct fromMap(Map<String, dynamic> data) =>
      GrouprequestStruct(
        group: data['group'] as DocumentReference?,
        date: data['date'] as DateTime?,
        accepted: data['accepted'] as bool?,
        createdby: data['createdby'] as DocumentReference?,
      );

  static GrouprequestStruct? maybeFromMap(dynamic data) => data is Map
      ? GrouprequestStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'group': _group,
        'date': _date,
        'accepted': _accepted,
        'createdby': _createdby,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'group': serializeParam(
          _group,
          ParamType.DocumentReference,
        ),
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
        'accepted': serializeParam(
          _accepted,
          ParamType.bool,
        ),
        'createdby': serializeParam(
          _createdby,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static GrouprequestStruct fromSerializableMap(Map<String, dynamic> data) =>
      GrouprequestStruct(
        group: deserializeParam(
          data['group'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['group'],
        ),
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
        accepted: deserializeParam(
          data['accepted'],
          ParamType.bool,
          false,
        ),
        createdby: deserializeParam(
          data['createdby'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
      );

  @override
  String toString() => 'GrouprequestStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GrouprequestStruct &&
        group == other.group &&
        date == other.date &&
        accepted == other.accepted &&
        createdby == other.createdby;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([group, date, accepted, createdby]);
}

GrouprequestStruct createGrouprequestStruct({
  DocumentReference? group,
  DateTime? date,
  bool? accepted,
  DocumentReference? createdby,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GrouprequestStruct(
      group: group,
      date: date,
      accepted: accepted,
      createdby: createdby,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GrouprequestStruct? updateGrouprequestStruct(
  GrouprequestStruct? grouprequest, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    grouprequest
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGrouprequestStructData(
  Map<String, dynamic> firestoreData,
  GrouprequestStruct? grouprequest,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (grouprequest == null) {
    return;
  }
  if (grouprequest.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && grouprequest.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final grouprequestData =
      getGrouprequestFirestoreData(grouprequest, forFieldValue);
  final nestedData =
      grouprequestData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = grouprequest.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGrouprequestFirestoreData(
  GrouprequestStruct? grouprequest, [
  bool forFieldValue = false,
]) {
  if (grouprequest == null) {
    return {};
  }
  final firestoreData = mapToFirestore(grouprequest.toMap());

  // Add any Firestore field values
  mapToFirestore(grouprequest.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGrouprequestListFirestoreData(
  List<GrouprequestStruct>? grouprequests,
) =>
    grouprequests?.map((e) => getGrouprequestFirestoreData(e, true)).toList() ??
    [];
