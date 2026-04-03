import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GameinviteRecord extends FirestoreRecord {
  GameinviteRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userinvited" field.
  DocumentReference? _userinvited;
  DocumentReference? get userinvited => _userinvited;
  bool hasUserinvited() => _userinvited != null;

  // "usersending" field.
  DocumentReference? _usersending;
  DocumentReference? get usersending => _usersending;
  bool hasUsersending() => _usersending != null;

  // "lobby" field.
  DocumentReference? _lobby;
  DocumentReference? get lobby => _lobby;
  bool hasLobby() => _lobby != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  bool hasCreatedat() => _createdat != null;

  void _initializeFields() {
    _userinvited = snapshotData['userinvited'] as DocumentReference?;
    _usersending = snapshotData['usersending'] as DocumentReference?;
    _lobby = snapshotData['lobby'] as DocumentReference?;
    _createdat = snapshotData['createdat'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('gameinvite');

  static Stream<GameinviteRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GameinviteRecord.fromSnapshot(s));

  static Future<GameinviteRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GameinviteRecord.fromSnapshot(s));

  static GameinviteRecord fromSnapshot(DocumentSnapshot snapshot) =>
      GameinviteRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GameinviteRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GameinviteRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GameinviteRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GameinviteRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createGameinviteRecordData({
  DocumentReference? userinvited,
  DocumentReference? usersending,
  DocumentReference? lobby,
  DateTime? createdat,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userinvited': userinvited,
      'usersending': usersending,
      'lobby': lobby,
      'createdat': createdat,
    }.withoutNulls,
  );

  return firestoreData;
}

class GameinviteRecordDocumentEquality implements Equality<GameinviteRecord> {
  const GameinviteRecordDocumentEquality();

  @override
  bool equals(GameinviteRecord? e1, GameinviteRecord? e2) {
    return e1?.userinvited == e2?.userinvited &&
        e1?.usersending == e2?.usersending &&
        e1?.lobby == e2?.lobby &&
        e1?.createdat == e2?.createdat;
  }

  @override
  int hash(GameinviteRecord? e) => const ListEquality()
      .hash([e?.userinvited, e?.usersending, e?.lobby, e?.createdat]);

  @override
  bool isValidKey(Object? o) => o is GameinviteRecord;
}
