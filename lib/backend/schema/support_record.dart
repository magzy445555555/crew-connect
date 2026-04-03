import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SupportRecord extends FirestoreRecord {
  SupportRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "issue" field.
  String? _issue;
  String get issue => _issue ?? '';
  bool hasIssue() => _issue != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "createddate" field.
  DateTime? _createddate;
  DateTime? get createddate => _createddate;
  bool hasCreateddate() => _createddate != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _issue = snapshotData['issue'] as String?;
    _image = snapshotData['image'] as String?;
    _createddate = snapshotData['createddate'] as DateTime?;
    _city = snapshotData['city'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('support');

  static Stream<SupportRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SupportRecord.fromSnapshot(s));

  static Future<SupportRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SupportRecord.fromSnapshot(s));

  static SupportRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SupportRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SupportRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SupportRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SupportRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SupportRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSupportRecordData({
  DocumentReference? user,
  String? issue,
  String? image,
  DateTime? createddate,
  String? city,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'issue': issue,
      'image': image,
      'createddate': createddate,
      'city': city,
    }.withoutNulls,
  );

  return firestoreData;
}

class SupportRecordDocumentEquality implements Equality<SupportRecord> {
  const SupportRecordDocumentEquality();

  @override
  bool equals(SupportRecord? e1, SupportRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.issue == e2?.issue &&
        e1?.image == e2?.image &&
        e1?.createddate == e2?.createddate &&
        e1?.city == e2?.city;
  }

  @override
  int hash(SupportRecord? e) => const ListEquality()
      .hash([e?.user, e?.issue, e?.image, e?.createddate, e?.city]);

  @override
  bool isValidKey(Object? o) => o is SupportRecord;
}
