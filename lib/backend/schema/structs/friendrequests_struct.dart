// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class FriendrequestsStruct extends FFFirebaseStruct {
  FriendrequestsStruct({
    DocumentReference? userwanted,
    bool? accepted,
    DateTime? createdat,
    DocumentReference? createdby,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _userwanted = userwanted,
        _accepted = accepted,
        _createdat = createdat,
        _createdby = createdby,
        super(firestoreUtilData);

  // "userwanted" field.
  DocumentReference? _userwanted;
  DocumentReference? get userwanted => _userwanted;
  set userwanted(DocumentReference? val) => _userwanted = val;

  bool hasUserwanted() => _userwanted != null;

  // "accepted" field.
  bool? _accepted;
  bool get accepted => _accepted ?? false;
  set accepted(bool? val) => _accepted = val;

  bool hasAccepted() => _accepted != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  set createdat(DateTime? val) => _createdat = val;

  bool hasCreatedat() => _createdat != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  set createdby(DocumentReference? val) => _createdby = val;

  bool hasCreatedby() => _createdby != null;

  static FriendrequestsStruct fromMap(Map<String, dynamic> data) =>
      FriendrequestsStruct(
        userwanted: data['userwanted'] as DocumentReference?,
        accepted: data['accepted'] as bool?,
        createdat: data['createdat'] as DateTime?,
        createdby: data['createdby'] as DocumentReference?,
      );

  static FriendrequestsStruct? maybeFromMap(dynamic data) => data is Map
      ? FriendrequestsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'userwanted': _userwanted,
        'accepted': _accepted,
        'createdat': _createdat,
        'createdby': _createdby,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'userwanted': serializeParam(
          _userwanted,
          ParamType.DocumentReference,
        ),
        'accepted': serializeParam(
          _accepted,
          ParamType.bool,
        ),
        'createdat': serializeParam(
          _createdat,
          ParamType.DateTime,
        ),
        'createdby': serializeParam(
          _createdby,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static FriendrequestsStruct fromSerializableMap(Map<String, dynamic> data) =>
      FriendrequestsStruct(
        userwanted: deserializeParam(
          data['userwanted'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        accepted: deserializeParam(
          data['accepted'],
          ParamType.bool,
          false,
        ),
        createdat: deserializeParam(
          data['createdat'],
          ParamType.DateTime,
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
  String toString() => 'FriendrequestsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FriendrequestsStruct &&
        userwanted == other.userwanted &&
        accepted == other.accepted &&
        createdat == other.createdat &&
        createdby == other.createdby;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([userwanted, accepted, createdat, createdby]);
}

FriendrequestsStruct createFriendrequestsStruct({
  DocumentReference? userwanted,
  bool? accepted,
  DateTime? createdat,
  DocumentReference? createdby,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    FriendrequestsStruct(
      userwanted: userwanted,
      accepted: accepted,
      createdat: createdat,
      createdby: createdby,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

FriendrequestsStruct? updateFriendrequestsStruct(
  FriendrequestsStruct? friendrequests, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    friendrequests
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addFriendrequestsStructData(
  Map<String, dynamic> firestoreData,
  FriendrequestsStruct? friendrequests,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (friendrequests == null) {
    return;
  }
  if (friendrequests.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && friendrequests.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final friendrequestsData =
      getFriendrequestsFirestoreData(friendrequests, forFieldValue);
  final nestedData =
      friendrequestsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = friendrequests.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getFriendrequestsFirestoreData(
  FriendrequestsStruct? friendrequests, [
  bool forFieldValue = false,
]) {
  if (friendrequests == null) {
    return {};
  }
  final firestoreData = mapToFirestore(friendrequests.toMap());

  // Add any Firestore field values
  mapToFirestore(friendrequests.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getFriendrequestsListFirestoreData(
  List<FriendrequestsStruct>? friendrequestss,
) =>
    friendrequestss
        ?.map((e) => getFriendrequestsFirestoreData(e, true))
        .toList() ??
    [];
