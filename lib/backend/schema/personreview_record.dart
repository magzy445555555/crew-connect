import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PersonreviewRecord extends FirestoreRecord {
  PersonreviewRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "comeback" field.
  String? _comeback;
  String get comeback => _comeback ?? '';
  bool hasComeback() => _comeback != null;

  // "personreviewed" field.
  DocumentReference? _personreviewed;
  DocumentReference? get personreviewed => _personreviewed;
  bool hasPersonreviewed() => _personreviewed != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  bool hasCreatedby() => _createdby != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  bool hasCreatedat() => _createdat != null;

  // "rating" field.
  double? _rating;
  double get rating => _rating ?? 0.0;
  bool hasRating() => _rating != null;

  void _initializeFields() {
    _comment = snapshotData['comment'] as String?;
    _comeback = snapshotData['comeback'] as String?;
    _personreviewed = snapshotData['personreviewed'] as DocumentReference?;
    _createdby = snapshotData['createdby'] as DocumentReference?;
    _createdat = snapshotData['createdat'] as DateTime?;
    _rating = castToType<double>(snapshotData['rating']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('personreview');

  static Stream<PersonreviewRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PersonreviewRecord.fromSnapshot(s));

  static Future<PersonreviewRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PersonreviewRecord.fromSnapshot(s));

  static PersonreviewRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PersonreviewRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PersonreviewRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PersonreviewRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PersonreviewRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PersonreviewRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPersonreviewRecordData({
  String? comment,
  String? comeback,
  DocumentReference? personreviewed,
  DocumentReference? createdby,
  DateTime? createdat,
  double? rating,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'comment': comment,
      'comeback': comeback,
      'personreviewed': personreviewed,
      'createdby': createdby,
      'createdat': createdat,
      'rating': rating,
    }.withoutNulls,
  );

  return firestoreData;
}

class PersonreviewRecordDocumentEquality
    implements Equality<PersonreviewRecord> {
  const PersonreviewRecordDocumentEquality();

  @override
  bool equals(PersonreviewRecord? e1, PersonreviewRecord? e2) {
    return e1?.comment == e2?.comment &&
        e1?.comeback == e2?.comeback &&
        e1?.personreviewed == e2?.personreviewed &&
        e1?.createdby == e2?.createdby &&
        e1?.createdat == e2?.createdat &&
        e1?.rating == e2?.rating;
  }

  @override
  int hash(PersonreviewRecord? e) => const ListEquality().hash([
        e?.comment,
        e?.comeback,
        e?.personreviewed,
        e?.createdby,
        e?.createdat,
        e?.rating
      ]);

  @override
  bool isValidKey(Object? o) => o is PersonreviewRecord;
}
