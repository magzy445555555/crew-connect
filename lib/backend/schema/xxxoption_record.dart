import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class XxxoptionRecord extends FirestoreRecord {
  XxxoptionRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "option" field.
  List<String>? _option;
  List<String> get option => _option ?? const [];
  bool hasOption() => _option != null;

  void _initializeFields() {
    _option = getDataList(snapshotData['option']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('xxxoption');

  static Stream<XxxoptionRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => XxxoptionRecord.fromSnapshot(s));

  static Future<XxxoptionRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => XxxoptionRecord.fromSnapshot(s));

  static XxxoptionRecord fromSnapshot(DocumentSnapshot snapshot) =>
      XxxoptionRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static XxxoptionRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      XxxoptionRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'XxxoptionRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is XxxoptionRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createXxxoptionRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class XxxoptionRecordDocumentEquality implements Equality<XxxoptionRecord> {
  const XxxoptionRecordDocumentEquality();

  @override
  bool equals(XxxoptionRecord? e1, XxxoptionRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.option, e2?.option);
  }

  @override
  int hash(XxxoptionRecord? e) => const ListEquality().hash([e?.option]);

  @override
  bool isValidKey(Object? o) => o is XxxoptionRecord;
}
