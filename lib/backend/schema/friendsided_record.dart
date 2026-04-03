import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FriendsidedRecord extends FirestoreRecord {
  FriendsidedRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "c1" field.
  List<String>? _c1;
  List<String> get c1 => _c1 ?? const [];
  bool hasC1() => _c1 != null;

  // "c2" field.
  List<String>? _c2;
  List<String> get c2 => _c2 ?? const [];
  bool hasC2() => _c2 != null;

  // "c3" field.
  List<String>? _c3;
  List<String> get c3 => _c3 ?? const [];
  bool hasC3() => _c3 != null;

  // "c4" field.
  List<String>? _c4;
  List<String> get c4 => _c4 ?? const [];
  bool hasC4() => _c4 != null;

  // "c5" field.
  List<String>? _c5;
  List<String> get c5 => _c5 ?? const [];
  bool hasC5() => _c5 != null;

  void _initializeFields() {
    _c1 = getDataList(snapshotData['c1']);
    _c2 = getDataList(snapshotData['c2']);
    _c3 = getDataList(snapshotData['c3']);
    _c4 = getDataList(snapshotData['c4']);
    _c5 = getDataList(snapshotData['c5']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Friendsided');

  static Stream<FriendsidedRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FriendsidedRecord.fromSnapshot(s));

  static Future<FriendsidedRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FriendsidedRecord.fromSnapshot(s));

  static FriendsidedRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FriendsidedRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FriendsidedRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FriendsidedRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FriendsidedRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FriendsidedRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFriendsidedRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class FriendsidedRecordDocumentEquality implements Equality<FriendsidedRecord> {
  const FriendsidedRecordDocumentEquality();

  @override
  bool equals(FriendsidedRecord? e1, FriendsidedRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.c1, e2?.c1) &&
        listEquality.equals(e1?.c2, e2?.c2) &&
        listEquality.equals(e1?.c3, e2?.c3) &&
        listEquality.equals(e1?.c4, e2?.c4) &&
        listEquality.equals(e1?.c5, e2?.c5);
  }

  @override
  int hash(FriendsidedRecord? e) =>
      const ListEquality().hash([e?.c1, e?.c2, e?.c3, e?.c4, e?.c5]);

  @override
  bool isValidKey(Object? o) => o is FriendsidedRecord;
}
