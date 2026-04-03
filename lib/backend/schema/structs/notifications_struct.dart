// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class NotificationsStruct extends FFFirebaseStruct {
  NotificationsStruct({
    DocumentReference? user,
    DateTime? creationdate,
    DocumentReference? usermadeit,
    DocumentReference? newmessage,
    DocumentReference? chat,
    DocumentReference? gameinvite,
    DocumentReference? datematch,
    DocumentReference? friendrequest,
    DocumentReference? lobby,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _user = user,
        _creationdate = creationdate,
        _usermadeit = usermadeit,
        _newmessage = newmessage,
        _chat = chat,
        _gameinvite = gameinvite,
        _datematch = datematch,
        _friendrequest = friendrequest,
        _lobby = lobby,
        super(firestoreUtilData);

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  set user(DocumentReference? val) => _user = val;

  bool hasUser() => _user != null;

  // "creationdate" field.
  DateTime? _creationdate;
  DateTime? get creationdate => _creationdate;
  set creationdate(DateTime? val) => _creationdate = val;

  bool hasCreationdate() => _creationdate != null;

  // "usermadeit" field.
  DocumentReference? _usermadeit;
  DocumentReference? get usermadeit => _usermadeit;
  set usermadeit(DocumentReference? val) => _usermadeit = val;

  bool hasUsermadeit() => _usermadeit != null;

  // "newmessage" field.
  DocumentReference? _newmessage;
  DocumentReference? get newmessage => _newmessage;
  set newmessage(DocumentReference? val) => _newmessage = val;

  bool hasNewmessage() => _newmessage != null;

  // "chat" field.
  DocumentReference? _chat;
  DocumentReference? get chat => _chat;
  set chat(DocumentReference? val) => _chat = val;

  bool hasChat() => _chat != null;

  // "gameinvite" field.
  DocumentReference? _gameinvite;
  DocumentReference? get gameinvite => _gameinvite;
  set gameinvite(DocumentReference? val) => _gameinvite = val;

  bool hasGameinvite() => _gameinvite != null;

  // "datematch" field.
  DocumentReference? _datematch;
  DocumentReference? get datematch => _datematch;
  set datematch(DocumentReference? val) => _datematch = val;

  bool hasDatematch() => _datematch != null;

  // "friendrequest" field.
  DocumentReference? _friendrequest;
  DocumentReference? get friendrequest => _friendrequest;
  set friendrequest(DocumentReference? val) => _friendrequest = val;

  bool hasFriendrequest() => _friendrequest != null;

  // "lobby" field.
  DocumentReference? _lobby;
  DocumentReference? get lobby => _lobby;
  set lobby(DocumentReference? val) => _lobby = val;

  bool hasLobby() => _lobby != null;

  static NotificationsStruct fromMap(Map<String, dynamic> data) =>
      NotificationsStruct(
        user: data['user'] as DocumentReference?,
        creationdate: data['creationdate'] as DateTime?,
        usermadeit: data['usermadeit'] as DocumentReference?,
        newmessage: data['newmessage'] as DocumentReference?,
        chat: data['chat'] as DocumentReference?,
        gameinvite: data['gameinvite'] as DocumentReference?,
        datematch: data['datematch'] as DocumentReference?,
        friendrequest: data['friendrequest'] as DocumentReference?,
        lobby: data['lobby'] as DocumentReference?,
      );

  static NotificationsStruct? maybeFromMap(dynamic data) => data is Map
      ? NotificationsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'user': _user,
        'creationdate': _creationdate,
        'usermadeit': _usermadeit,
        'newmessage': _newmessage,
        'chat': _chat,
        'gameinvite': _gameinvite,
        'datematch': _datematch,
        'friendrequest': _friendrequest,
        'lobby': _lobby,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'user': serializeParam(
          _user,
          ParamType.DocumentReference,
        ),
        'creationdate': serializeParam(
          _creationdate,
          ParamType.DateTime,
        ),
        'usermadeit': serializeParam(
          _usermadeit,
          ParamType.DocumentReference,
        ),
        'newmessage': serializeParam(
          _newmessage,
          ParamType.DocumentReference,
        ),
        'chat': serializeParam(
          _chat,
          ParamType.DocumentReference,
        ),
        'gameinvite': serializeParam(
          _gameinvite,
          ParamType.DocumentReference,
        ),
        'datematch': serializeParam(
          _datematch,
          ParamType.DocumentReference,
        ),
        'friendrequest': serializeParam(
          _friendrequest,
          ParamType.DocumentReference,
        ),
        'lobby': serializeParam(
          _lobby,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static NotificationsStruct fromSerializableMap(Map<String, dynamic> data) =>
      NotificationsStruct(
        user: deserializeParam(
          data['user'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        creationdate: deserializeParam(
          data['creationdate'],
          ParamType.DateTime,
          false,
        ),
        usermadeit: deserializeParam(
          data['usermadeit'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        newmessage: deserializeParam(
          data['newmessage'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['chat_messages'],
        ),
        chat: deserializeParam(
          data['chat'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['chats'],
        ),
        gameinvite: deserializeParam(
          data['gameinvite'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['gameinvite'],
        ),
        datematch: deserializeParam(
          data['datematch'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        friendrequest: deserializeParam(
          data['friendrequest'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['friendrequests'],
        ),
        lobby: deserializeParam(
          data['lobby'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['lobby'],
        ),
      );

  @override
  String toString() => 'NotificationsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is NotificationsStruct &&
        user == other.user &&
        creationdate == other.creationdate &&
        usermadeit == other.usermadeit &&
        newmessage == other.newmessage &&
        chat == other.chat &&
        gameinvite == other.gameinvite &&
        datematch == other.datematch &&
        friendrequest == other.friendrequest &&
        lobby == other.lobby;
  }

  @override
  int get hashCode => const ListEquality().hash([
        user,
        creationdate,
        usermadeit,
        newmessage,
        chat,
        gameinvite,
        datematch,
        friendrequest,
        lobby
      ]);
}

NotificationsStruct createNotificationsStruct({
  DocumentReference? user,
  DateTime? creationdate,
  DocumentReference? usermadeit,
  DocumentReference? newmessage,
  DocumentReference? chat,
  DocumentReference? gameinvite,
  DocumentReference? datematch,
  DocumentReference? friendrequest,
  DocumentReference? lobby,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    NotificationsStruct(
      user: user,
      creationdate: creationdate,
      usermadeit: usermadeit,
      newmessage: newmessage,
      chat: chat,
      gameinvite: gameinvite,
      datematch: datematch,
      friendrequest: friendrequest,
      lobby: lobby,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

NotificationsStruct? updateNotificationsStruct(
  NotificationsStruct? notifications, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    notifications
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addNotificationsStructData(
  Map<String, dynamic> firestoreData,
  NotificationsStruct? notifications,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (notifications == null) {
    return;
  }
  if (notifications.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && notifications.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final notificationsData =
      getNotificationsFirestoreData(notifications, forFieldValue);
  final nestedData =
      notificationsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = notifications.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getNotificationsFirestoreData(
  NotificationsStruct? notifications, [
  bool forFieldValue = false,
]) {
  if (notifications == null) {
    return {};
  }
  final firestoreData = mapToFirestore(notifications.toMap());

  // Add any Firestore field values
  mapToFirestore(notifications.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getNotificationsListFirestoreData(
  List<NotificationsStruct>? notificationss,
) =>
    notificationss
        ?.map((e) => getNotificationsFirestoreData(e, true))
        .toList() ??
    [];
