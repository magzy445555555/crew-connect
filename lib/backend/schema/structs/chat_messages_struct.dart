// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ChatMessagesStruct extends FFFirebaseStruct {
  ChatMessagesStruct({
    DocumentReference? chat,
    DocumentReference? user,
    String? text,
    DateTime? timestamp,
    String? image,
    String? video,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _chat = chat,
        _user = user,
        _text = text,
        _timestamp = timestamp,
        _image = image,
        _video = video,
        super(firestoreUtilData);

  // "chat" field.
  DocumentReference? _chat;
  DocumentReference? get chat => _chat;
  set chat(DocumentReference? val) => _chat = val;

  bool hasChat() => _chat != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  set user(DocumentReference? val) => _user = val;

  bool hasUser() => _user != null;

  // "text" field.
  String? _text;
  String get text => _text ?? '';
  set text(String? val) => _text = val;

  bool hasText() => _text != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  set timestamp(DateTime? val) => _timestamp = val;

  bool hasTimestamp() => _timestamp != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "video" field.
  String? _video;
  String get video => _video ?? '';
  set video(String? val) => _video = val;

  bool hasVideo() => _video != null;

  static ChatMessagesStruct fromMap(Map<String, dynamic> data) =>
      ChatMessagesStruct(
        chat: data['chat'] as DocumentReference?,
        user: data['user'] as DocumentReference?,
        text: data['text'] as String?,
        timestamp: data['timestamp'] as DateTime?,
        image: data['image'] as String?,
        video: data['video'] as String?,
      );

  static ChatMessagesStruct? maybeFromMap(dynamic data) => data is Map
      ? ChatMessagesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'chat': _chat,
        'user': _user,
        'text': _text,
        'timestamp': _timestamp,
        'image': _image,
        'video': _video,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'chat': serializeParam(
          _chat,
          ParamType.DocumentReference,
        ),
        'user': serializeParam(
          _user,
          ParamType.DocumentReference,
        ),
        'text': serializeParam(
          _text,
          ParamType.String,
        ),
        'timestamp': serializeParam(
          _timestamp,
          ParamType.DateTime,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'video': serializeParam(
          _video,
          ParamType.String,
        ),
      }.withoutNulls;

  static ChatMessagesStruct fromSerializableMap(Map<String, dynamic> data) =>
      ChatMessagesStruct(
        chat: deserializeParam(
          data['chat'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['chats'],
        ),
        user: deserializeParam(
          data['user'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        text: deserializeParam(
          data['text'],
          ParamType.String,
          false,
        ),
        timestamp: deserializeParam(
          data['timestamp'],
          ParamType.DateTime,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        video: deserializeParam(
          data['video'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ChatMessagesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesStruct &&
        chat == other.chat &&
        user == other.user &&
        text == other.text &&
        timestamp == other.timestamp &&
        image == other.image &&
        video == other.video;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([chat, user, text, timestamp, image, video]);
}

ChatMessagesStruct createChatMessagesStruct({
  DocumentReference? chat,
  DocumentReference? user,
  String? text,
  DateTime? timestamp,
  String? image,
  String? video,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ChatMessagesStruct(
      chat: chat,
      user: user,
      text: text,
      timestamp: timestamp,
      image: image,
      video: video,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ChatMessagesStruct? updateChatMessagesStruct(
  ChatMessagesStruct? chatMessages, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    chatMessages
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addChatMessagesStructData(
  Map<String, dynamic> firestoreData,
  ChatMessagesStruct? chatMessages,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (chatMessages == null) {
    return;
  }
  if (chatMessages.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && chatMessages.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final chatMessagesData =
      getChatMessagesFirestoreData(chatMessages, forFieldValue);
  final nestedData =
      chatMessagesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = chatMessages.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getChatMessagesFirestoreData(
  ChatMessagesStruct? chatMessages, [
  bool forFieldValue = false,
]) {
  if (chatMessages == null) {
    return {};
  }
  final firestoreData = mapToFirestore(chatMessages.toMap());

  // Add any Firestore field values
  mapToFirestore(chatMessages.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getChatMessagesListFirestoreData(
  List<ChatMessagesStruct>? chatMessagess,
) =>
    chatMessagess?.map((e) => getChatMessagesFirestoreData(e, true)).toList() ??
    [];
