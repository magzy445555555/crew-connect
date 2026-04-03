import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReportRecord extends FirestoreRecord {
  ReportRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  bool hasCreatedby() => _createdby != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "timecreated" field.
  DateTime? _timecreated;
  DateTime? get timecreated => _timecreated;
  bool hasTimecreated() => _timecreated != null;

  // "dealtwith" field.
  bool? _dealtwith;
  bool get dealtwith => _dealtwith ?? false;
  bool hasDealtwith() => _dealtwith != null;

  // "userreported" field.
  String? _userreported;
  String get userreported => _userreported ?? '';
  bool hasUserreported() => _userreported != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  void _initializeFields() {
    _createdby = snapshotData['createdby'] as DocumentReference?;
    _description = snapshotData['description'] as String?;
    _timecreated = snapshotData['timecreated'] as DateTime?;
    _dealtwith = snapshotData['dealtwith'] as bool?;
    _userreported = snapshotData['userreported'] as String?;
    _image = snapshotData['image'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('report');

  static Stream<ReportRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReportRecord.fromSnapshot(s));

  static Future<ReportRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReportRecord.fromSnapshot(s));

  static ReportRecord fromSnapshot(DocumentSnapshot snapshot) => ReportRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReportRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReportRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReportRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReportRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReportRecordData({
  DocumentReference? createdby,
  String? description,
  DateTime? timecreated,
  bool? dealtwith,
  String? userreported,
  String? image,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'createdby': createdby,
      'description': description,
      'timecreated': timecreated,
      'dealtwith': dealtwith,
      'userreported': userreported,
      'image': image,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReportRecordDocumentEquality implements Equality<ReportRecord> {
  const ReportRecordDocumentEquality();

  @override
  bool equals(ReportRecord? e1, ReportRecord? e2) {
    return e1?.createdby == e2?.createdby &&
        e1?.description == e2?.description &&
        e1?.timecreated == e2?.timecreated &&
        e1?.dealtwith == e2?.dealtwith &&
        e1?.userreported == e2?.userreported &&
        e1?.image == e2?.image;
  }

  @override
  int hash(ReportRecord? e) => const ListEquality().hash([
        e?.createdby,
        e?.description,
        e?.timecreated,
        e?.dealtwith,
        e?.userreported,
        e?.image
      ]);

  @override
  bool isValidKey(Object? o) => o is ReportRecord;
}
