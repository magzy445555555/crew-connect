// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CardgameStruct extends FFFirebaseStruct {
  CardgameStruct({
    String? xxxoption,
    String? card,
    String? player1,
    String? player2,
    String? player3,
    String? player4,
    String? player5,
    List<String>? allplayers,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _xxxoption = xxxoption,
        _card = card,
        _player1 = player1,
        _player2 = player2,
        _player3 = player3,
        _player4 = player4,
        _player5 = player5,
        _allplayers = allplayers,
        super(firestoreUtilData);

  // "xxxoption" field.
  String? _xxxoption;
  String get xxxoption => _xxxoption ?? '';
  set xxxoption(String? val) => _xxxoption = val;

  bool hasXxxoption() => _xxxoption != null;

  // "card" field.
  String? _card;
  String get card => _card ?? '';
  set card(String? val) => _card = val;

  bool hasCard() => _card != null;

  // "player1" field.
  String? _player1;
  String get player1 => _player1 ?? '';
  set player1(String? val) => _player1 = val;

  bool hasPlayer1() => _player1 != null;

  // "player2" field.
  String? _player2;
  String get player2 => _player2 ?? '';
  set player2(String? val) => _player2 = val;

  bool hasPlayer2() => _player2 != null;

  // "player3" field.
  String? _player3;
  String get player3 => _player3 ?? '';
  set player3(String? val) => _player3 = val;

  bool hasPlayer3() => _player3 != null;

  // "player4" field.
  String? _player4;
  String get player4 => _player4 ?? '';
  set player4(String? val) => _player4 = val;

  bool hasPlayer4() => _player4 != null;

  // "player5" field.
  String? _player5;
  String get player5 => _player5 ?? '';
  set player5(String? val) => _player5 = val;

  bool hasPlayer5() => _player5 != null;

  // "allplayers" field.
  List<String>? _allplayers;
  List<String> get allplayers => _allplayers ?? const [];
  set allplayers(List<String>? val) => _allplayers = val;

  void updateAllplayers(Function(List<String>) updateFn) {
    updateFn(_allplayers ??= []);
  }

  bool hasAllplayers() => _allplayers != null;

  static CardgameStruct fromMap(Map<String, dynamic> data) => CardgameStruct(
        xxxoption: data['xxxoption'] as String?,
        card: data['card'] as String?,
        player1: data['player1'] as String?,
        player2: data['player2'] as String?,
        player3: data['player3'] as String?,
        player4: data['player4'] as String?,
        player5: data['player5'] as String?,
        allplayers: getDataList(data['allplayers']),
      );

  static CardgameStruct? maybeFromMap(dynamic data) =>
      data is Map ? CardgameStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'xxxoption': _xxxoption,
        'card': _card,
        'player1': _player1,
        'player2': _player2,
        'player3': _player3,
        'player4': _player4,
        'player5': _player5,
        'allplayers': _allplayers,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'xxxoption': serializeParam(
          _xxxoption,
          ParamType.String,
        ),
        'card': serializeParam(
          _card,
          ParamType.String,
        ),
        'player1': serializeParam(
          _player1,
          ParamType.String,
        ),
        'player2': serializeParam(
          _player2,
          ParamType.String,
        ),
        'player3': serializeParam(
          _player3,
          ParamType.String,
        ),
        'player4': serializeParam(
          _player4,
          ParamType.String,
        ),
        'player5': serializeParam(
          _player5,
          ParamType.String,
        ),
        'allplayers': serializeParam(
          _allplayers,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static CardgameStruct fromSerializableMap(Map<String, dynamic> data) =>
      CardgameStruct(
        xxxoption: deserializeParam(
          data['xxxoption'],
          ParamType.String,
          false,
        ),
        card: deserializeParam(
          data['card'],
          ParamType.String,
          false,
        ),
        player1: deserializeParam(
          data['player1'],
          ParamType.String,
          false,
        ),
        player2: deserializeParam(
          data['player2'],
          ParamType.String,
          false,
        ),
        player3: deserializeParam(
          data['player3'],
          ParamType.String,
          false,
        ),
        player4: deserializeParam(
          data['player4'],
          ParamType.String,
          false,
        ),
        player5: deserializeParam(
          data['player5'],
          ParamType.String,
          false,
        ),
        allplayers: deserializeParam<String>(
          data['allplayers'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'CardgameStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is CardgameStruct &&
        xxxoption == other.xxxoption &&
        card == other.card &&
        player1 == other.player1 &&
        player2 == other.player2 &&
        player3 == other.player3 &&
        player4 == other.player4 &&
        player5 == other.player5 &&
        listEquality.equals(allplayers, other.allplayers);
  }

  @override
  int get hashCode => const ListEquality().hash([
        xxxoption,
        card,
        player1,
        player2,
        player3,
        player4,
        player5,
        allplayers
      ]);
}

CardgameStruct createCardgameStruct({
  String? xxxoption,
  String? card,
  String? player1,
  String? player2,
  String? player3,
  String? player4,
  String? player5,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CardgameStruct(
      xxxoption: xxxoption,
      card: card,
      player1: player1,
      player2: player2,
      player3: player3,
      player4: player4,
      player5: player5,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CardgameStruct? updateCardgameStruct(
  CardgameStruct? cardgame, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    cardgame
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCardgameStructData(
  Map<String, dynamic> firestoreData,
  CardgameStruct? cardgame,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (cardgame == null) {
    return;
  }
  if (cardgame.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && cardgame.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final cardgameData = getCardgameFirestoreData(cardgame, forFieldValue);
  final nestedData = cardgameData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = cardgame.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCardgameFirestoreData(
  CardgameStruct? cardgame, [
  bool forFieldValue = false,
]) {
  if (cardgame == null) {
    return {};
  }
  final firestoreData = mapToFirestore(cardgame.toMap());

  // Add any Firestore field values
  mapToFirestore(cardgame.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCardgameListFirestoreData(
  List<CardgameStruct>? cardgames,
) =>
    cardgames?.map((e) => getCardgameFirestoreData(e, true)).toList() ?? [];
