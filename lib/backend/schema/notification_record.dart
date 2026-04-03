import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationRecord extends FirestoreRecord {
  NotificationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "creationdate" field.
  DateTime? _creationdate;
  DateTime? get creationdate => _creationdate;
  bool hasCreationdate() => _creationdate != null;

  // "newmessage" field.
  DocumentReference? _newmessage;
  DocumentReference? get newmessage => _newmessage;
  bool hasNewmessage() => _newmessage != null;

  // "chat" field.
  DocumentReference? _chat;
  DocumentReference? get chat => _chat;
  bool hasChat() => _chat != null;

  // "gameinvite" field.
  DocumentReference? _gameinvite;
  DocumentReference? get gameinvite => _gameinvite;
  bool hasGameinvite() => _gameinvite != null;

  // "usermadeit" field.
  DocumentReference? _usermadeit;
  DocumentReference? get usermadeit => _usermadeit;
  bool hasUsermadeit() => _usermadeit != null;

  // "datematch" field.
  DocumentReference? _datematch;
  DocumentReference? get datematch => _datematch;
  bool hasDatematch() => _datematch != null;

  // "friendrequest" field.
  DocumentReference? _friendrequest;
  DocumentReference? get friendrequest => _friendrequest;
  bool hasFriendrequest() => _friendrequest != null;

  // "lobby" field.
  DocumentReference? _lobby;
  DocumentReference? get lobby => _lobby;
  bool hasLobby() => _lobby != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _creationdate = snapshotData['creationdate'] as DateTime?;
    _newmessage = snapshotData['newmessage'] as DocumentReference?;
    _chat = snapshotData['chat'] as DocumentReference?;
    _gameinvite = snapshotData['gameinvite'] as DocumentReference?;
    _usermadeit = snapshotData['usermadeit'] as DocumentReference?;
    _datematch = snapshotData['datematch'] as DocumentReference?;
    _friendrequest = snapshotData['friendrequest'] as DocumentReference?;
    _lobby = snapshotData['lobby'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('notification');

  static Stream<NotificationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NotificationRecord.fromSnapshot(s));

  static Future<NotificationRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NotificationRecord.fromSnapshot(s));

  static NotificationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NotificationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NotificationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NotificationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NotificationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NotificationRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNotificationRecordData({
  DocumentReference? user,
  DateTime? creationdate,
  DocumentReference? newmessage,
  DocumentReference? chat,
  DocumentReference? gameinvite,
  DocumentReference? usermadeit,
  DocumentReference? datematch,
  DocumentReference? friendrequest,
  DocumentReference? lobby,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'creationdate': creationdate,
      'newmessage': newmessage,
      'chat': chat,
      'gameinvite': gameinvite,
      'usermadeit': usermadeit,
      'datematch': datematch,
      'friendrequest': friendrequest,
      'lobby': lobby,
    }.withoutNulls,
  );

  return firestoreData;
}

class NotificationRecordDocumentEquality
    implements Equality<NotificationRecord> {
  const NotificationRecordDocumentEquality();

  @override
  bool equals(NotificationRecord? e1, NotificationRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.creationdate == e2?.creationdate &&
        e1?.newmessage == e2?.newmessage &&
        e1?.chat == e2?.chat &&
        e1?.gameinvite == e2?.gameinvite &&
        e1?.usermadeit == e2?.usermadeit &&
        e1?.datematch == e2?.datematch &&
        e1?.friendrequest == e2?.friendrequest &&
        e1?.lobby == e2?.lobby;
  }

  @override
  int hash(NotificationRecord? e) => const ListEquality().hash([
        e?.user,
        e?.creationdate,
        e?.newmessage,
        e?.chat,
        e?.gameinvite,
        e?.usermadeit,
        e?.datematch,
        e?.friendrequest,
        e?.lobby
      ]);

  @override
  bool isValidKey(Object? o) => o is NotificationRecord;
}
