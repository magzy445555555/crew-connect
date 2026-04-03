// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PersonreviewStruct extends FFFirebaseStruct {
  PersonreviewStruct({
    String? comment,
    String? comeback,
    DocumentReference? personreviewed,
    DocumentReference? createdby,
    DateTime? createdat,
    double? rating,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _comment = comment,
        _comeback = comeback,
        _personreviewed = personreviewed,
        _createdby = createdby,
        _createdat = createdat,
        _rating = rating,
        super(firestoreUtilData);

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  set comment(String? val) => _comment = val;

  bool hasComment() => _comment != null;

  // "comeback" field.
  String? _comeback;
  String get comeback => _comeback ?? '';
  set comeback(String? val) => _comeback = val;

  bool hasComeback() => _comeback != null;

  // "personreviewed" field.
  DocumentReference? _personreviewed;
  DocumentReference? get personreviewed => _personreviewed;
  set personreviewed(DocumentReference? val) => _personreviewed = val;

  bool hasPersonreviewed() => _personreviewed != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  set createdby(DocumentReference? val) => _createdby = val;

  bool hasCreatedby() => _createdby != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  set createdat(DateTime? val) => _createdat = val;

  bool hasCreatedat() => _createdat != null;

  // "rating" field.
  double? _rating;
  double get rating => _rating ?? 0.0;
  set rating(double? val) => _rating = val;

  void incrementRating(double amount) => rating = rating + amount;

  bool hasRating() => _rating != null;

  static PersonreviewStruct fromMap(Map<String, dynamic> data) =>
      PersonreviewStruct(
        comment: data['comment'] as String?,
        comeback: data['comeback'] as String?,
        personreviewed: data['personreviewed'] as DocumentReference?,
        createdby: data['createdby'] as DocumentReference?,
        createdat: data['createdat'] as DateTime?,
        rating: castToType<double>(data['rating']),
      );

  static PersonreviewStruct? maybeFromMap(dynamic data) => data is Map
      ? PersonreviewStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'comment': _comment,
        'comeback': _comeback,
        'personreviewed': _personreviewed,
        'createdby': _createdby,
        'createdat': _createdat,
        'rating': _rating,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'comment': serializeParam(
          _comment,
          ParamType.String,
        ),
        'comeback': serializeParam(
          _comeback,
          ParamType.String,
        ),
        'personreviewed': serializeParam(
          _personreviewed,
          ParamType.DocumentReference,
        ),
        'createdby': serializeParam(
          _createdby,
          ParamType.DocumentReference,
        ),
        'createdat': serializeParam(
          _createdat,
          ParamType.DateTime,
        ),
        'rating': serializeParam(
          _rating,
          ParamType.double,
        ),
      }.withoutNulls;

  static PersonreviewStruct fromSerializableMap(Map<String, dynamic> data) =>
      PersonreviewStruct(
        comment: deserializeParam(
          data['comment'],
          ParamType.String,
          false,
        ),
        comeback: deserializeParam(
          data['comeback'],
          ParamType.String,
          false,
        ),
        personreviewed: deserializeParam(
          data['personreviewed'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        createdby: deserializeParam(
          data['createdby'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        createdat: deserializeParam(
          data['createdat'],
          ParamType.DateTime,
          false,
        ),
        rating: deserializeParam(
          data['rating'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'PersonreviewStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PersonreviewStruct &&
        comment == other.comment &&
        comeback == other.comeback &&
        personreviewed == other.personreviewed &&
        createdby == other.createdby &&
        createdat == other.createdat &&
        rating == other.rating;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([comment, comeback, personreviewed, createdby, createdat, rating]);
}

PersonreviewStruct createPersonreviewStruct({
  String? comment,
  String? comeback,
  DocumentReference? personreviewed,
  DocumentReference? createdby,
  DateTime? createdat,
  double? rating,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PersonreviewStruct(
      comment: comment,
      comeback: comeback,
      personreviewed: personreviewed,
      createdby: createdby,
      createdat: createdat,
      rating: rating,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PersonreviewStruct? updatePersonreviewStruct(
  PersonreviewStruct? personreview, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    personreview
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPersonreviewStructData(
  Map<String, dynamic> firestoreData,
  PersonreviewStruct? personreview,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (personreview == null) {
    return;
  }
  if (personreview.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && personreview.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final personreviewData =
      getPersonreviewFirestoreData(personreview, forFieldValue);
  final nestedData =
      personreviewData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = personreview.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPersonreviewFirestoreData(
  PersonreviewStruct? personreview, [
  bool forFieldValue = false,
]) {
  if (personreview == null) {
    return {};
  }
  final firestoreData = mapToFirestore(personreview.toMap());

  // Add any Firestore field values
  mapToFirestore(personreview.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPersonreviewListFirestoreData(
  List<PersonreviewStruct>? personreviews,
) =>
    personreviews?.map((e) => getPersonreviewFirestoreData(e, true)).toList() ??
    [];
