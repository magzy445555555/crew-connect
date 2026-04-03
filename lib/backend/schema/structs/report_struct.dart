// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ReportStruct extends FFFirebaseStruct {
  ReportStruct({
    DocumentReference? createdby,
    String? description,
    DateTime? timecreated,
    bool? dealtwith,
    String? userreported,
    String? image,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _createdby = createdby,
        _description = description,
        _timecreated = timecreated,
        _dealtwith = dealtwith,
        _userreported = userreported,
        _image = image,
        super(firestoreUtilData);

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  set createdby(DocumentReference? val) => _createdby = val;

  bool hasCreatedby() => _createdby != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "timecreated" field.
  DateTime? _timecreated;
  DateTime? get timecreated => _timecreated;
  set timecreated(DateTime? val) => _timecreated = val;

  bool hasTimecreated() => _timecreated != null;

  // "dealtwith" field.
  bool? _dealtwith;
  bool get dealtwith => _dealtwith ?? false;
  set dealtwith(bool? val) => _dealtwith = val;

  bool hasDealtwith() => _dealtwith != null;

  // "userreported" field.
  String? _userreported;
  String get userreported => _userreported ?? '';
  set userreported(String? val) => _userreported = val;

  bool hasUserreported() => _userreported != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  static ReportStruct fromMap(Map<String, dynamic> data) => ReportStruct(
        createdby: data['createdby'] as DocumentReference?,
        description: data['description'] as String?,
        timecreated: data['timecreated'] as DateTime?,
        dealtwith: data['dealtwith'] as bool?,
        userreported: data['userreported'] as String?,
        image: data['image'] as String?,
      );

  static ReportStruct? maybeFromMap(dynamic data) =>
      data is Map ? ReportStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'createdby': _createdby,
        'description': _description,
        'timecreated': _timecreated,
        'dealtwith': _dealtwith,
        'userreported': _userreported,
        'image': _image,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'createdby': serializeParam(
          _createdby,
          ParamType.DocumentReference,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'timecreated': serializeParam(
          _timecreated,
          ParamType.DateTime,
        ),
        'dealtwith': serializeParam(
          _dealtwith,
          ParamType.bool,
        ),
        'userreported': serializeParam(
          _userreported,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
      }.withoutNulls;

  static ReportStruct fromSerializableMap(Map<String, dynamic> data) =>
      ReportStruct(
        createdby: deserializeParam(
          data['createdby'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        timecreated: deserializeParam(
          data['timecreated'],
          ParamType.DateTime,
          false,
        ),
        dealtwith: deserializeParam(
          data['dealtwith'],
          ParamType.bool,
          false,
        ),
        userreported: deserializeParam(
          data['userreported'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ReportStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ReportStruct &&
        createdby == other.createdby &&
        description == other.description &&
        timecreated == other.timecreated &&
        dealtwith == other.dealtwith &&
        userreported == other.userreported &&
        image == other.image;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [createdby, description, timecreated, dealtwith, userreported, image]);
}

ReportStruct createReportStruct({
  DocumentReference? createdby,
  String? description,
  DateTime? timecreated,
  bool? dealtwith,
  String? userreported,
  String? image,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ReportStruct(
      createdby: createdby,
      description: description,
      timecreated: timecreated,
      dealtwith: dealtwith,
      userreported: userreported,
      image: image,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ReportStruct? updateReportStruct(
  ReportStruct? report, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    report
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addReportStructData(
  Map<String, dynamic> firestoreData,
  ReportStruct? report,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (report == null) {
    return;
  }
  if (report.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && report.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final reportData = getReportFirestoreData(report, forFieldValue);
  final nestedData = reportData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = report.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getReportFirestoreData(
  ReportStruct? report, [
  bool forFieldValue = false,
]) {
  if (report == null) {
    return {};
  }
  final firestoreData = mapToFirestore(report.toMap());

  // Add any Firestore field values
  mapToFirestore(report.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getReportListFirestoreData(
  List<ReportStruct>? reports,
) =>
    reports?.map((e) => getReportFirestoreData(e, true)).toList() ?? [];
