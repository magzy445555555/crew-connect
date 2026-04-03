import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FriendrequestsRecord extends FirestoreRecord {
  FriendrequestsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userwanted" field.
  DocumentReference? _userwanted;
  DocumentReference? get userwanted => _userwanted;
  bool hasUserwanted() => _userwanted != null;

  // "accepted" field.
  bool? _accepted;
  bool get accepted => _accepted ?? false;
  bool hasAccepted() => _accepted != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  bool hasCreatedat() => _createdat != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  bool hasCreatedby() => _createdby != null;

  void _initializeFields() {
    _userwanted = snapshotData['userwanted'] as DocumentReference?;
    _accepted = snapshotData['accepted'] as bool?;
    _createdat = snapshotData['createdat'] as DateTime?;
    _createdby = snapshotData['createdby'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('friendrequests');

  static Stream<FriendrequestsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FriendrequestsRecord.fromSnapshot(s));

  static Future<FriendrequestsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FriendrequestsRecord.fromSnapshot(s));

  static FriendrequestsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FriendrequestsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FriendrequestsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FriendrequestsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FriendrequestsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FriendrequestsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFriendrequestsRecordData({
  DocumentReference? userwanted,
  bool? accepted,
  DateTime? createdat,
  DocumentReference? createdby,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userwanted': userwanted,
      'accepted': accepted,
      'createdat': createdat,
      'createdby': createdby,
    }.withoutNulls,
  );

  return firestoreData;
}

class FriendrequestsRecordDocumentEquality
    implements Equality<FriendrequestsRecord> {
  const FriendrequestsRecordDocumentEquality();

  @override
  bool equals(FriendrequestsRecord? e1, FriendrequestsRecord? e2) {
    return e1?.userwanted == e2?.userwanted &&
        e1?.accepted == e2?.accepted &&
        e1?.createdat == e2?.createdat &&
        e1?.createdby == e2?.createdby;
  }

  @override
  int hash(FriendrequestsRecord? e) => const ListEquality()
      .hash([e?.userwanted, e?.accepted, e?.createdat, e?.createdby]);

  @override
  bool isValidKey(Object? o) => o is FriendrequestsRecord;
}
