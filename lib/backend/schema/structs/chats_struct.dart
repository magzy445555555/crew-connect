// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChatsStruct extends FFFirebaseStruct {
  ChatsStruct({
    List<DocumentReference>? users,
    DocumentReference? userA,
    DocumentReference? userB,
    String? lastMessage,
    DateTime? lastMessageTime,
    DocumentReference? lastMessageSentBy,
    List<DocumentReference>? lastMessageSeenBy,
    int? groupChatId,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _users = users,
        _userA = userA,
        _userB = userB,
        _lastMessage = lastMessage,
        _lastMessageTime = lastMessageTime,
        _lastMessageSentBy = lastMessageSentBy,
        _lastMessageSeenBy = lastMessageSeenBy,
        _groupChatId = groupChatId,
        super(firestoreUtilData);

  // "users" field.
  List<DocumentReference>? _users;
  List<DocumentReference> get users => _users ?? const [];
  set users(List<DocumentReference>? val) => _users = val;

  void updateUsers(Function(List<DocumentReference>) updateFn) {
    updateFn(_users ??= []);
  }

  bool hasUsers() => _users != null;

  // "user_a" field.
  DocumentReference? _userA;
  DocumentReference? get userA => _userA;
  set userA(DocumentReference? val) => _userA = val;

  bool hasUserA() => _userA != null;

  // "user_b" field.
  DocumentReference? _userB;
  DocumentReference? get userB => _userB;
  set userB(DocumentReference? val) => _userB = val;

  bool hasUserB() => _userB != null;

  // "last_message" field.
  String? _lastMessage;
  String get lastMessage => _lastMessage ?? '';
  set lastMessage(String? val) => _lastMessage = val;

  bool hasLastMessage() => _lastMessage != null;

  // "last_message_time" field.
  DateTime? _lastMessageTime;
  DateTime? get lastMessageTime => _lastMessageTime;
  set lastMessageTime(DateTime? val) => _lastMessageTime = val;

  bool hasLastMessageTime() => _lastMessageTime != null;

  // "last_message_sent_by" field.
  DocumentReference? _lastMessageSentBy;
  DocumentReference? get lastMessageSentBy => _lastMessageSentBy;
  set lastMessageSentBy(DocumentReference? val) => _lastMessageSentBy = val;

  bool hasLastMessageSentBy() => _lastMessageSentBy != null;

  // "last_message_seen_by" field.
  List<DocumentReference>? _lastMessageSeenBy;
  List<DocumentReference> get lastMessageSeenBy =>
      _lastMessageSeenBy ?? const [];
  set lastMessageSeenBy(List<DocumentReference>? val) =>
      _lastMessageSeenBy = val;

  void updateLastMessageSeenBy(Function(List<DocumentReference>) updateFn) {
    updateFn(_lastMessageSeenBy ??= []);
  }

  bool hasLastMessageSeenBy() => _lastMessageSeenBy != null;

  // "group_chat_id" field.
  int? _groupChatId;
  int get groupChatId => _groupChatId ?? 0;
  set groupChatId(int? val) => _groupChatId = val;

  void incrementGroupChatId(int amount) => groupChatId = groupChatId + amount;

  bool hasGroupChatId() => _groupChatId != null;

  static ChatsStruct fromMap(Map<String, dynamic> data) => ChatsStruct(
        users: getDataList(data['users']),
        userA: data['user_a'] as DocumentReference?,
        userB: data['user_b'] as DocumentReference?,
        lastMessage: data['last_message'] as String?,
        lastMessageTime: data['last_message_time'] as DateTime?,
        lastMessageSentBy: data['last_message_sent_by'] as DocumentReference?,
        lastMessageSeenBy: getDataList(data['last_message_seen_by']),
        groupChatId: castToType<int>(data['group_chat_id']),
      );

  static ChatsStruct? maybeFromMap(dynamic data) =>
      data is Map ? ChatsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'users': _users,
        'user_a': _userA,
        'user_b': _userB,
        'last_message': _lastMessage,
        'last_message_time': _lastMessageTime,
        'last_message_sent_by': _lastMessageSentBy,
        'last_message_seen_by': _lastMessageSeenBy,
        'group_chat_id': _groupChatId,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'users': serializeParam(
          _users,
          ParamType.DocumentReference,
          isList: true,
        ),
        'user_a': serializeParam(
          _userA,
          ParamType.DocumentReference,
        ),
        'user_b': serializeParam(
          _userB,
          ParamType.DocumentReference,
        ),
        'last_message': serializeParam(
          _lastMessage,
          ParamType.String,
        ),
        'last_message_time': serializeParam(
          _lastMessageTime,
          ParamType.DateTime,
        ),
        'last_message_sent_by': serializeParam(
          _lastMessageSentBy,
          ParamType.DocumentReference,
        ),
        'last_message_seen_by': serializeParam(
          _lastMessageSeenBy,
          ParamType.DocumentReference,
          isList: true,
        ),
        'group_chat_id': serializeParam(
          _groupChatId,
          ParamType.int,
        ),
      }.withoutNulls;

  static ChatsStruct fromSerializableMap(Map<String, dynamic> data) =>
      ChatsStruct(
        users: deserializeParam<DocumentReference>(
          data['users'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        userA: deserializeParam(
          data['user_a'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        userB: deserializeParam(
          data['user_b'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        lastMessage: deserializeParam(
          data['last_message'],
          ParamType.String,
          false,
        ),
        lastMessageTime: deserializeParam(
          data['last_message_time'],
          ParamType.DateTime,
          false,
        ),
        lastMessageSentBy: deserializeParam(
          data['last_message_sent_by'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        lastMessageSeenBy: deserializeParam<DocumentReference>(
          data['last_message_seen_by'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        groupChatId: deserializeParam(
          data['group_chat_id'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ChatsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ChatsStruct &&
        listEquality.equals(users, other.users) &&
        userA == other.userA &&
        userB == other.userB &&
        lastMessage == other.lastMessage &&
        lastMessageTime == other.lastMessageTime &&
        lastMessageSentBy == other.lastMessageSentBy &&
        listEquality.equals(lastMessageSeenBy, other.lastMessageSeenBy) &&
        groupChatId == other.groupChatId;
  }

  @override
  int get hashCode => const ListEquality().hash([
        users,
        userA,
        userB,
        lastMessage,
        lastMessageTime,
        lastMessageSentBy,
        lastMessageSeenBy,
        groupChatId
      ]);
}

ChatsStruct createChatsStruct({
  DocumentReference? userA,
  DocumentReference? userB,
  String? lastMessage,
  DateTime? lastMessageTime,
  DocumentReference? lastMessageSentBy,
  int? groupChatId,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ChatsStruct(
      userA: userA,
      userB: userB,
      lastMessage: lastMessage,
      lastMessageTime: lastMessageTime,
      lastMessageSentBy: lastMessageSentBy,
      groupChatId: groupChatId,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ChatsStruct? updateChatsStruct(
  ChatsStruct? chats, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    chats
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addChatsStructData(
  Map<String, dynamic> firestoreData,
  ChatsStruct? chats,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (chats == null) {
    return;
  }
  if (chats.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && chats.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final chatsData = getChatsFirestoreData(chats, forFieldValue);
  final nestedData = chatsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = chats.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getChatsFirestoreData(
  ChatsStruct? chats, [
  bool forFieldValue = false,
]) {
  if (chats == null) {
    return {};
  }
  final firestoreData = mapToFirestore(chats.toMap());

  // Add any Firestore field values
  mapToFirestore(chats.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getChatsListFirestoreData(
  List<ChatsStruct>? chatss,
) =>
    chatss?.map((e) => getChatsFirestoreData(e, true)).toList() ?? [];
