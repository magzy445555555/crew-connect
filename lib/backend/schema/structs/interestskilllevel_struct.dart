// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InterestskilllevelStruct extends FFFirebaseStruct {
  InterestskilllevelStruct({
    Interests? interest,
    DocumentReference? user,
    int? skill,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _interest = interest,
        _user = user,
        _skill = skill,
        super(firestoreUtilData);

  // "interest" field.
  Interests? _interest;
  Interests? get interest => _interest;
  set interest(Interests? val) => _interest = val;

  bool hasInterest() => _interest != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  set user(DocumentReference? val) => _user = val;

  bool hasUser() => _user != null;

  // "skill" field.
  int? _skill;
  int get skill => _skill ?? 0;
  set skill(int? val) => _skill = val;

  void incrementSkill(int amount) => skill = skill + amount;

  bool hasSkill() => _skill != null;

  static InterestskilllevelStruct fromMap(Map<String, dynamic> data) =>
      InterestskilllevelStruct(
        interest: data['interest'] is Interests
            ? data['interest']
            : deserializeEnum<Interests>(data['interest']),
        user: data['user'] as DocumentReference?,
        skill: castToType<int>(data['skill']),
      );

  static InterestskilllevelStruct? maybeFromMap(dynamic data) => data is Map
      ? InterestskilllevelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'interest': _interest?.serialize(),
        'user': _user,
        'skill': _skill,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'interest': serializeParam(
          _interest,
          ParamType.Enum,
        ),
        'user': serializeParam(
          _user,
          ParamType.DocumentReference,
        ),
        'skill': serializeParam(
          _skill,
          ParamType.int,
        ),
      }.withoutNulls;

  static InterestskilllevelStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      InterestskilllevelStruct(
        interest: deserializeParam<Interests>(
          data['interest'],
          ParamType.Enum,
          false,
        ),
        user: deserializeParam(
          data['user'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        skill: deserializeParam(
          data['skill'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'InterestskilllevelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is InterestskilllevelStruct &&
        interest == other.interest &&
        user == other.user &&
        skill == other.skill;
  }

  @override
  int get hashCode => const ListEquality().hash([interest, user, skill]);
}

InterestskilllevelStruct createInterestskilllevelStruct({
  Interests? interest,
  DocumentReference? user,
  int? skill,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    InterestskilllevelStruct(
      interest: interest,
      user: user,
      skill: skill,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

InterestskilllevelStruct? updateInterestskilllevelStruct(
  InterestskilllevelStruct? interestskilllevel, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    interestskilllevel
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addInterestskilllevelStructData(
  Map<String, dynamic> firestoreData,
  InterestskilllevelStruct? interestskilllevel,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (interestskilllevel == null) {
    return;
  }
  if (interestskilllevel.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && interestskilllevel.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final interestskilllevelData =
      getInterestskilllevelFirestoreData(interestskilllevel, forFieldValue);
  final nestedData =
      interestskilllevelData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      interestskilllevel.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getInterestskilllevelFirestoreData(
  InterestskilllevelStruct? interestskilllevel, [
  bool forFieldValue = false,
]) {
  if (interestskilllevel == null) {
    return {};
  }
  final firestoreData = mapToFirestore(interestskilllevel.toMap());

  // Add any Firestore field values
  mapToFirestore(interestskilllevel.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getInterestskilllevelListFirestoreData(
  List<InterestskilllevelStruct>? interestskilllevels,
) =>
    interestskilllevels
        ?.map((e) => getInterestskilllevelFirestoreData(e, true))
        .toList() ??
    [];
