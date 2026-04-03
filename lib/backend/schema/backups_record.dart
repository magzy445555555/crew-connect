import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BackupsRecord extends FirestoreRecord {
  BackupsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "laughlines" field.
  List<String>? _laughlines;
  List<String> get laughlines => _laughlines ?? const [];
  bool hasLaughlines() => _laughlines != null;

  // "story" field.
  List<String>? _story;
  List<String> get story => _story ?? const [];
  bool hasStory() => _story != null;

  // "burn" field.
  List<String>? _burn;
  List<String> get burn => _burn ?? const [];
  bool hasBurn() => _burn != null;

  // "xxx" field.
  List<String>? _xxx;
  List<String> get xxx => _xxx ?? const [];
  bool hasXxx() => _xxx != null;

  void _initializeFields() {
    _laughlines = getDataList(snapshotData['laughlines']);
    _story = getDataList(snapshotData['story']);
    _burn = getDataList(snapshotData['burn']);
    _xxx = getDataList(snapshotData['xxx']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('backups');

  static Stream<BackupsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BackupsRecord.fromSnapshot(s));

  static Future<BackupsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BackupsRecord.fromSnapshot(s));

  static BackupsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BackupsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BackupsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BackupsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BackupsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BackupsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBackupsRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class BackupsRecordDocumentEquality implements Equality<BackupsRecord> {
  const BackupsRecordDocumentEquality();

  @override
  bool equals(BackupsRecord? e1, BackupsRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.laughlines, e2?.laughlines) &&
        listEquality.equals(e1?.story, e2?.story) &&
        listEquality.equals(e1?.burn, e2?.burn) &&
        listEquality.equals(e1?.xxx, e2?.xxx);
  }

  @override
  int hash(BackupsRecord? e) =>
      const ListEquality().hash([e?.laughlines, e?.story, e?.burn, e?.xxx]);

  @override
  bool isValidKey(Object? o) => o is BackupsRecord;
}
