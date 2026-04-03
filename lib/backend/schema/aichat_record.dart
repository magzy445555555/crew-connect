import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AichatRecord extends FirestoreRecord {
  AichatRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  bool hasMessage() => _message != null;

  // "role" field.
  Role? _role;
  Role? get role => _role;
  bool hasRole() => _role != null;

  void _initializeFields() {
    _message = snapshotData['message'] as String?;
    _role = snapshotData['role'] is Role
        ? snapshotData['role']
        : deserializeEnum<Role>(snapshotData['role']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('aichat');

  static Stream<AichatRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AichatRecord.fromSnapshot(s));

  static Future<AichatRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AichatRecord.fromSnapshot(s));

  static AichatRecord fromSnapshot(DocumentSnapshot snapshot) => AichatRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AichatRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AichatRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AichatRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AichatRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAichatRecordData({
  String? message,
  Role? role,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'message': message,
      'role': role,
    }.withoutNulls,
  );

  return firestoreData;
}

class AichatRecordDocumentEquality implements Equality<AichatRecord> {
  const AichatRecordDocumentEquality();

  @override
  bool equals(AichatRecord? e1, AichatRecord? e2) {
    return e1?.message == e2?.message && e1?.role == e2?.role;
  }

  @override
  int hash(AichatRecord? e) => const ListEquality().hash([e?.message, e?.role]);

  @override
  bool isValidKey(Object? o) => o is AichatRecord;
}
