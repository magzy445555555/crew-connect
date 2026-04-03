import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InterestskilllevelRecord extends FirestoreRecord {
  InterestskilllevelRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "interest" field.
  Interests? _interest;
  Interests? get interest => _interest;
  bool hasInterest() => _interest != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "skill" field.
  int? _skill;
  int get skill => _skill ?? 0;
  bool hasSkill() => _skill != null;

  void _initializeFields() {
    _interest = snapshotData['interest'] is Interests
        ? snapshotData['interest']
        : deserializeEnum<Interests>(snapshotData['interest']);
    _user = snapshotData['user'] as DocumentReference?;
    _skill = castToType<int>(snapshotData['skill']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('interestskilllevel');

  static Stream<InterestskilllevelRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => InterestskilllevelRecord.fromSnapshot(s));

  static Future<InterestskilllevelRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => InterestskilllevelRecord.fromSnapshot(s));

  static InterestskilllevelRecord fromSnapshot(DocumentSnapshot snapshot) =>
      InterestskilllevelRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static InterestskilllevelRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      InterestskilllevelRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'InterestskilllevelRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is InterestskilllevelRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createInterestskilllevelRecordData({
  Interests? interest,
  DocumentReference? user,
  int? skill,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'interest': interest,
      'user': user,
      'skill': skill,
    }.withoutNulls,
  );

  return firestoreData;
}

class InterestskilllevelRecordDocumentEquality
    implements Equality<InterestskilllevelRecord> {
  const InterestskilllevelRecordDocumentEquality();

  @override
  bool equals(InterestskilllevelRecord? e1, InterestskilllevelRecord? e2) {
    return e1?.interest == e2?.interest &&
        e1?.user == e2?.user &&
        e1?.skill == e2?.skill;
  }

  @override
  int hash(InterestskilllevelRecord? e) =>
      const ListEquality().hash([e?.interest, e?.user, e?.skill]);

  @override
  bool isValidKey(Object? o) => o is InterestskilllevelRecord;
}
