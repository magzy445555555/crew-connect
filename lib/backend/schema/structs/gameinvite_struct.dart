// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class GameinviteStruct extends FFFirebaseStruct {
  GameinviteStruct({
    DocumentReference? userinvited,
    DocumentReference? usersending,
    DocumentReference? lobby,
    DateTime? createdat,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _userinvited = userinvited,
        _usersending = usersending,
        _lobby = lobby,
        _createdat = createdat,
        super(firestoreUtilData);

  // "userinvited" field.
  DocumentReference? _userinvited;
  DocumentReference? get userinvited => _userinvited;
  set userinvited(DocumentReference? val) => _userinvited = val;

  bool hasUserinvited() => _userinvited != null;

  // "usersending" field.
  DocumentReference? _usersending;
  DocumentReference? get usersending => _usersending;
  set usersending(DocumentReference? val) => _usersending = val;

  bool hasUsersending() => _usersending != null;

  // "lobby" field.
  DocumentReference? _lobby;
  DocumentReference? get lobby => _lobby;
  set lobby(DocumentReference? val) => _lobby = val;

  bool hasLobby() => _lobby != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  set createdat(DateTime? val) => _createdat = val;

  bool hasCreatedat() => _createdat != null;

  static GameinviteStruct fromMap(Map<String, dynamic> data) =>
      GameinviteStruct(
        userinvited: data['userinvited'] as DocumentReference?,
        usersending: data['usersending'] as DocumentReference?,
        lobby: data['lobby'] as DocumentReference?,
        createdat: data['createdat'] as DateTime?,
      );

  static GameinviteStruct? maybeFromMap(dynamic data) => data is Map
      ? GameinviteStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'userinvited': _userinvited,
        'usersending': _usersending,
        'lobby': _lobby,
        'createdat': _createdat,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'userinvited': serializeParam(
          _userinvited,
          ParamType.DocumentReference,
        ),
        'usersending': serializeParam(
          _usersending,
          ParamType.DocumentReference,
        ),
        'lobby': serializeParam(
          _lobby,
          ParamType.DocumentReference,
        ),
        'createdat': serializeParam(
          _createdat,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static GameinviteStruct fromSerializableMap(Map<String, dynamic> data) =>
      GameinviteStruct(
        userinvited: deserializeParam(
          data['userinvited'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        usersending: deserializeParam(
          data['usersending'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        lobby: deserializeParam(
          data['lobby'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['lobby'],
        ),
        createdat: deserializeParam(
          data['createdat'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'GameinviteStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GameinviteStruct &&
        userinvited == other.userinvited &&
        usersending == other.usersending &&
        lobby == other.lobby &&
        createdat == other.createdat;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([userinvited, usersending, lobby, createdat]);
}

GameinviteStruct createGameinviteStruct({
  DocumentReference? userinvited,
  DocumentReference? usersending,
  DocumentReference? lobby,
  DateTime? createdat,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GameinviteStruct(
      userinvited: userinvited,
      usersending: usersending,
      lobby: lobby,
      createdat: createdat,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GameinviteStruct? updateGameinviteStruct(
  GameinviteStruct? gameinvite, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    gameinvite
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGameinviteStructData(
  Map<String, dynamic> firestoreData,
  GameinviteStruct? gameinvite,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (gameinvite == null) {
    return;
  }
  if (gameinvite.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && gameinvite.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final gameinviteData = getGameinviteFirestoreData(gameinvite, forFieldValue);
  final nestedData = gameinviteData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = gameinvite.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGameinviteFirestoreData(
  GameinviteStruct? gameinvite, [
  bool forFieldValue = false,
]) {
  if (gameinvite == null) {
    return {};
  }
  final firestoreData = mapToFirestore(gameinvite.toMap());

  // Add any Firestore field values
  mapToFirestore(gameinvite.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGameinviteListFirestoreData(
  List<GameinviteStruct>? gameinvites,
) =>
    gameinvites?.map((e) => getGameinviteFirestoreData(e, true)).toList() ?? [];
