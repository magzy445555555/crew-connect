import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GrouprequestRecord extends FirestoreRecord {
  GrouprequestRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "group" field.
  DocumentReference? _group;
  DocumentReference? get group => _group;
  bool hasGroup() => _group != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "acccepted" field.
  bool? _acccepted;
  bool get acccepted => _acccepted ?? false;
  bool hasAcccepted() => _acccepted != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  bool hasCreatedby() => _createdby != null;

  void _initializeFields() {
    _group = snapshotData['group'] as DocumentReference?;
    _date = snapshotData['date'] as DateTime?;
    _acccepted = snapshotData['acccepted'] as bool?;
    _createdby = snapshotData['createdby'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('grouprequest');

  static Stream<GrouprequestRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GrouprequestRecord.fromSnapshot(s));

  static Future<GrouprequestRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GrouprequestRecord.fromSnapshot(s));

  static GrouprequestRecord fromSnapshot(DocumentSnapshot snapshot) =>
      GrouprequestRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GrouprequestRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GrouprequestRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GrouprequestRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GrouprequestRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createGrouprequestRecordData({
  DocumentReference? group,
  DateTime? date,
  bool? acccepted,
  DocumentReference? createdby,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'group': group,
      'date': date,
      'acccepted': acccepted,
      'createdby': createdby,
    }.withoutNulls,
  );

  return firestoreData;
}

class GrouprequestRecordDocumentEquality
    implements Equality<GrouprequestRecord> {
  const GrouprequestRecordDocumentEquality();

  @override
  bool equals(GrouprequestRecord? e1, GrouprequestRecord? e2) {
    return e1?.group == e2?.group &&
        e1?.date == e2?.date &&
        e1?.acccepted == e2?.acccepted &&
        e1?.createdby == e2?.createdby;
  }

  @override
  int hash(GrouprequestRecord? e) => const ListEquality()
      .hash([e?.group, e?.date, e?.acccepted, e?.createdby]);

  @override
  bool isValidKey(Object? o) => o is GrouprequestRecord;
}
