// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SupportStruct extends FFFirebaseStruct {
  SupportStruct({
    DocumentReference? user,
    String? issue,
    String? image,
    DateTime? creationdate,
    String? city,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _user = user,
        _issue = issue,
        _image = image,
        _creationdate = creationdate,
        _city = city,
        super(firestoreUtilData);

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  set user(DocumentReference? val) => _user = val;

  bool hasUser() => _user != null;

  // "issue" field.
  String? _issue;
  String get issue => _issue ?? '';
  set issue(String? val) => _issue = val;

  bool hasIssue() => _issue != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "creationdate" field.
  DateTime? _creationdate;
  DateTime? get creationdate => _creationdate;
  set creationdate(DateTime? val) => _creationdate = val;

  bool hasCreationdate() => _creationdate != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  static SupportStruct fromMap(Map<String, dynamic> data) => SupportStruct(
        user: data['user'] as DocumentReference?,
        issue: data['issue'] as String?,
        image: data['image'] as String?,
        creationdate: data['creationdate'] as DateTime?,
        city: data['city'] as String?,
      );

  static SupportStruct? maybeFromMap(dynamic data) =>
      data is Map ? SupportStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'user': _user,
        'issue': _issue,
        'image': _image,
        'creationdate': _creationdate,
        'city': _city,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'user': serializeParam(
          _user,
          ParamType.DocumentReference,
        ),
        'issue': serializeParam(
          _issue,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'creationdate': serializeParam(
          _creationdate,
          ParamType.DateTime,
        ),
        'city': serializeParam(
          _city,
          ParamType.String,
        ),
      }.withoutNulls;

  static SupportStruct fromSerializableMap(Map<String, dynamic> data) =>
      SupportStruct(
        user: deserializeParam(
          data['user'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        issue: deserializeParam(
          data['issue'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        creationdate: deserializeParam(
          data['creationdate'],
          ParamType.DateTime,
          false,
        ),
        city: deserializeParam(
          data['city'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SupportStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SupportStruct &&
        user == other.user &&
        issue == other.issue &&
        image == other.image &&
        creationdate == other.creationdate &&
        city == other.city;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([user, issue, image, creationdate, city]);
}

SupportStruct createSupportStruct({
  DocumentReference? user,
  String? issue,
  String? image,
  DateTime? creationdate,
  String? city,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SupportStruct(
      user: user,
      issue: issue,
      image: image,
      creationdate: creationdate,
      city: city,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SupportStruct? updateSupportStruct(
  SupportStruct? support, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    support
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSupportStructData(
  Map<String, dynamic> firestoreData,
  SupportStruct? support,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (support == null) {
    return;
  }
  if (support.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && support.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final supportData = getSupportFirestoreData(support, forFieldValue);
  final nestedData = supportData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = support.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSupportFirestoreData(
  SupportStruct? support, [
  bool forFieldValue = false,
]) {
  if (support == null) {
    return {};
  }
  final firestoreData = mapToFirestore(support.toMap());

  // Add any Firestore field values
  mapToFirestore(support.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSupportListFirestoreData(
  List<SupportStruct>? supports,
) =>
    supports?.map((e) => getSupportFirestoreData(e, true)).toList() ?? [];
