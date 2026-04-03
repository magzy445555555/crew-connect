import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ThemeRecord extends FirestoreRecord {
  ThemeRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "list" field.
  List<String>? _list;
  List<String> get list => _list ?? const [];
  bool hasList() => _list != null;

  void _initializeFields() {
    _list = getDataList(snapshotData['list']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('theme');

  static Stream<ThemeRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ThemeRecord.fromSnapshot(s));

  static Future<ThemeRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ThemeRecord.fromSnapshot(s));

  static ThemeRecord fromSnapshot(DocumentSnapshot snapshot) => ThemeRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ThemeRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ThemeRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ThemeRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ThemeRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createThemeRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class ThemeRecordDocumentEquality implements Equality<ThemeRecord> {
  const ThemeRecordDocumentEquality();

  @override
  bool equals(ThemeRecord? e1, ThemeRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.list, e2?.list);
  }

  @override
  int hash(ThemeRecord? e) => const ListEquality().hash([e?.list]);

  @override
  bool isValidKey(Object? o) => o is ThemeRecord;
}
