// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LobbyStruct extends FFFirebaseStruct {
  LobbyStruct({
    DocumentReference? player1,
    DocumentReference? player2,
    DocumentReference? player3,
    DocumentReference? player4,
    DocumentReference? player5,
    String? card1,
    String? card2,
    String? card3,
    String? card4,
    String? card5,
    List<String>? answer1,
    List<String>? answer2,
    List<String>? answer3,
    List<String>? answer4,
    List<String>? answer5,
    List<DocumentReference>? gameplayers,
    Gametype? gametype,
    String? theme,
    DocumentReference? themeplayer,
    String? redirect,
    int? vote1,
    int? vote2,
    int? vote3,
    int? vote4,
    int? vote5,
    List<int>? votelist,
    int? winnerindex,
    List<int>? order,
    int? round,
    DocumentReference? next,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _player1 = player1,
        _player2 = player2,
        _player3 = player3,
        _player4 = player4,
        _player5 = player5,
        _card1 = card1,
        _card2 = card2,
        _card3 = card3,
        _card4 = card4,
        _card5 = card5,
        _answer1 = answer1,
        _answer2 = answer2,
        _answer3 = answer3,
        _answer4 = answer4,
        _answer5 = answer5,
        _gameplayers = gameplayers,
        _gametype = gametype,
        _theme = theme,
        _themeplayer = themeplayer,
        _redirect = redirect,
        _vote1 = vote1,
        _vote2 = vote2,
        _vote3 = vote3,
        _vote4 = vote4,
        _vote5 = vote5,
        _votelist = votelist,
        _winnerindex = winnerindex,
        _order = order,
        _round = round,
        _next = next,
        super(firestoreUtilData);

  // "Player1" field.
  DocumentReference? _player1;
  DocumentReference? get player1 => _player1;
  set player1(DocumentReference? val) => _player1 = val;

  bool hasPlayer1() => _player1 != null;

  // "Player2" field.
  DocumentReference? _player2;
  DocumentReference? get player2 => _player2;
  set player2(DocumentReference? val) => _player2 = val;

  bool hasPlayer2() => _player2 != null;

  // "Player3" field.
  DocumentReference? _player3;
  DocumentReference? get player3 => _player3;
  set player3(DocumentReference? val) => _player3 = val;

  bool hasPlayer3() => _player3 != null;

  // "Player4" field.
  DocumentReference? _player4;
  DocumentReference? get player4 => _player4;
  set player4(DocumentReference? val) => _player4 = val;

  bool hasPlayer4() => _player4 != null;

  // "Player5" field.
  DocumentReference? _player5;
  DocumentReference? get player5 => _player5;
  set player5(DocumentReference? val) => _player5 = val;

  bool hasPlayer5() => _player5 != null;

  // "Card1" field.
  String? _card1;
  String get card1 => _card1 ?? '';
  set card1(String? val) => _card1 = val;

  bool hasCard1() => _card1 != null;

  // "Card2" field.
  String? _card2;
  String get card2 => _card2 ?? '';
  set card2(String? val) => _card2 = val;

  bool hasCard2() => _card2 != null;

  // "Card3" field.
  String? _card3;
  String get card3 => _card3 ?? '';
  set card3(String? val) => _card3 = val;

  bool hasCard3() => _card3 != null;

  // "Card4" field.
  String? _card4;
  String get card4 => _card4 ?? '';
  set card4(String? val) => _card4 = val;

  bool hasCard4() => _card4 != null;

  // "Card5" field.
  String? _card5;
  String get card5 => _card5 ?? '';
  set card5(String? val) => _card5 = val;

  bool hasCard5() => _card5 != null;

  // "Answer1" field.
  List<String>? _answer1;
  List<String> get answer1 => _answer1 ?? const [];
  set answer1(List<String>? val) => _answer1 = val;

  void updateAnswer1(Function(List<String>) updateFn) {
    updateFn(_answer1 ??= []);
  }

  bool hasAnswer1() => _answer1 != null;

  // "Answer2" field.
  List<String>? _answer2;
  List<String> get answer2 => _answer2 ?? const [];
  set answer2(List<String>? val) => _answer2 = val;

  void updateAnswer2(Function(List<String>) updateFn) {
    updateFn(_answer2 ??= []);
  }

  bool hasAnswer2() => _answer2 != null;

  // "Answer3" field.
  List<String>? _answer3;
  List<String> get answer3 => _answer3 ?? const [];
  set answer3(List<String>? val) => _answer3 = val;

  void updateAnswer3(Function(List<String>) updateFn) {
    updateFn(_answer3 ??= []);
  }

  bool hasAnswer3() => _answer3 != null;

  // "Answer4" field.
  List<String>? _answer4;
  List<String> get answer4 => _answer4 ?? const [];
  set answer4(List<String>? val) => _answer4 = val;

  void updateAnswer4(Function(List<String>) updateFn) {
    updateFn(_answer4 ??= []);
  }

  bool hasAnswer4() => _answer4 != null;

  // "Answer5" field.
  List<String>? _answer5;
  List<String> get answer5 => _answer5 ?? const [];
  set answer5(List<String>? val) => _answer5 = val;

  void updateAnswer5(Function(List<String>) updateFn) {
    updateFn(_answer5 ??= []);
  }

  bool hasAnswer5() => _answer5 != null;

  // "Gameplayers" field.
  List<DocumentReference>? _gameplayers;
  List<DocumentReference> get gameplayers => _gameplayers ?? const [];
  set gameplayers(List<DocumentReference>? val) => _gameplayers = val;

  void updateGameplayers(Function(List<DocumentReference>) updateFn) {
    updateFn(_gameplayers ??= []);
  }

  bool hasGameplayers() => _gameplayers != null;

  // "Gametype" field.
  Gametype? _gametype;
  Gametype? get gametype => _gametype;
  set gametype(Gametype? val) => _gametype = val;

  bool hasGametype() => _gametype != null;

  // "Theme" field.
  String? _theme;
  String get theme => _theme ?? '';
  set theme(String? val) => _theme = val;

  bool hasTheme() => _theme != null;

  // "Themeplayer" field.
  DocumentReference? _themeplayer;
  DocumentReference? get themeplayer => _themeplayer;
  set themeplayer(DocumentReference? val) => _themeplayer = val;

  bool hasThemeplayer() => _themeplayer != null;

  // "Redirect" field.
  String? _redirect;
  String get redirect => _redirect ?? '';
  set redirect(String? val) => _redirect = val;

  bool hasRedirect() => _redirect != null;

  // "vote1" field.
  int? _vote1;
  int get vote1 => _vote1 ?? 0;
  set vote1(int? val) => _vote1 = val;

  void incrementVote1(int amount) => vote1 = vote1 + amount;

  bool hasVote1() => _vote1 != null;

  // "vote2" field.
  int? _vote2;
  int get vote2 => _vote2 ?? 0;
  set vote2(int? val) => _vote2 = val;

  void incrementVote2(int amount) => vote2 = vote2 + amount;

  bool hasVote2() => _vote2 != null;

  // "vote3" field.
  int? _vote3;
  int get vote3 => _vote3 ?? 0;
  set vote3(int? val) => _vote3 = val;

  void incrementVote3(int amount) => vote3 = vote3 + amount;

  bool hasVote3() => _vote3 != null;

  // "vote4" field.
  int? _vote4;
  int get vote4 => _vote4 ?? 0;
  set vote4(int? val) => _vote4 = val;

  void incrementVote4(int amount) => vote4 = vote4 + amount;

  bool hasVote4() => _vote4 != null;

  // "vote5" field.
  int? _vote5;
  int get vote5 => _vote5 ?? 0;
  set vote5(int? val) => _vote5 = val;

  void incrementVote5(int amount) => vote5 = vote5 + amount;

  bool hasVote5() => _vote5 != null;

  // "votelist" field.
  List<int>? _votelist;
  List<int> get votelist => _votelist ?? const [];
  set votelist(List<int>? val) => _votelist = val;

  void updateVotelist(Function(List<int>) updateFn) {
    updateFn(_votelist ??= []);
  }

  bool hasVotelist() => _votelist != null;

  // "winnerindex" field.
  int? _winnerindex;
  int get winnerindex => _winnerindex ?? 0;
  set winnerindex(int? val) => _winnerindex = val;

  void incrementWinnerindex(int amount) => winnerindex = winnerindex + amount;

  bool hasWinnerindex() => _winnerindex != null;

  // "order" field.
  List<int>? _order;
  List<int> get order => _order ?? const [];
  set order(List<int>? val) => _order = val;

  void updateOrder(Function(List<int>) updateFn) {
    updateFn(_order ??= []);
  }

  bool hasOrder() => _order != null;

  // "round" field.
  int? _round;
  int get round => _round ?? 0;
  set round(int? val) => _round = val;

  void incrementRound(int amount) => round = round + amount;

  bool hasRound() => _round != null;

  // "next" field.
  DocumentReference? _next;
  DocumentReference? get next => _next;
  set next(DocumentReference? val) => _next = val;

  bool hasNext() => _next != null;

  static LobbyStruct fromMap(Map<String, dynamic> data) => LobbyStruct(
        player1: data['Player1'] as DocumentReference?,
        player2: data['Player2'] as DocumentReference?,
        player3: data['Player3'] as DocumentReference?,
        player4: data['Player4'] as DocumentReference?,
        player5: data['Player5'] as DocumentReference?,
        card1: data['Card1'] as String?,
        card2: data['Card2'] as String?,
        card3: data['Card3'] as String?,
        card4: data['Card4'] as String?,
        card5: data['Card5'] as String?,
        answer1: getDataList(data['Answer1']),
        answer2: getDataList(data['Answer2']),
        answer3: getDataList(data['Answer3']),
        answer4: getDataList(data['Answer4']),
        answer5: getDataList(data['Answer5']),
        gameplayers: getDataList(data['Gameplayers']),
        gametype: data['Gametype'] is Gametype
            ? data['Gametype']
            : deserializeEnum<Gametype>(data['Gametype']),
        theme: data['Theme'] as String?,
        themeplayer: data['Themeplayer'] as DocumentReference?,
        redirect: data['Redirect'] as String?,
        vote1: castToType<int>(data['vote1']),
        vote2: castToType<int>(data['vote2']),
        vote3: castToType<int>(data['vote3']),
        vote4: castToType<int>(data['vote4']),
        vote5: castToType<int>(data['vote5']),
        votelist: getDataList(data['votelist']),
        winnerindex: castToType<int>(data['winnerindex']),
        order: getDataList(data['order']),
        round: castToType<int>(data['round']),
        next: data['next'] as DocumentReference?,
      );

  static LobbyStruct? maybeFromMap(dynamic data) =>
      data is Map ? LobbyStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Player1': _player1,
        'Player2': _player2,
        'Player3': _player3,
        'Player4': _player4,
        'Player5': _player5,
        'Card1': _card1,
        'Card2': _card2,
        'Card3': _card3,
        'Card4': _card4,
        'Card5': _card5,
        'Answer1': _answer1,
        'Answer2': _answer2,
        'Answer3': _answer3,
        'Answer4': _answer4,
        'Answer5': _answer5,
        'Gameplayers': _gameplayers,
        'Gametype': _gametype?.serialize(),
        'Theme': _theme,
        'Themeplayer': _themeplayer,
        'Redirect': _redirect,
        'vote1': _vote1,
        'vote2': _vote2,
        'vote3': _vote3,
        'vote4': _vote4,
        'vote5': _vote5,
        'votelist': _votelist,
        'winnerindex': _winnerindex,
        'order': _order,
        'round': _round,
        'next': _next,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Player1': serializeParam(
          _player1,
          ParamType.DocumentReference,
        ),
        'Player2': serializeParam(
          _player2,
          ParamType.DocumentReference,
        ),
        'Player3': serializeParam(
          _player3,
          ParamType.DocumentReference,
        ),
        'Player4': serializeParam(
          _player4,
          ParamType.DocumentReference,
        ),
        'Player5': serializeParam(
          _player5,
          ParamType.DocumentReference,
        ),
        'Card1': serializeParam(
          _card1,
          ParamType.String,
        ),
        'Card2': serializeParam(
          _card2,
          ParamType.String,
        ),
        'Card3': serializeParam(
          _card3,
          ParamType.String,
        ),
        'Card4': serializeParam(
          _card4,
          ParamType.String,
        ),
        'Card5': serializeParam(
          _card5,
          ParamType.String,
        ),
        'Answer1': serializeParam(
          _answer1,
          ParamType.String,
          isList: true,
        ),
        'Answer2': serializeParam(
          _answer2,
          ParamType.String,
          isList: true,
        ),
        'Answer3': serializeParam(
          _answer3,
          ParamType.String,
          isList: true,
        ),
        'Answer4': serializeParam(
          _answer4,
          ParamType.String,
          isList: true,
        ),
        'Answer5': serializeParam(
          _answer5,
          ParamType.String,
          isList: true,
        ),
        'Gameplayers': serializeParam(
          _gameplayers,
          ParamType.DocumentReference,
          isList: true,
        ),
        'Gametype': serializeParam(
          _gametype,
          ParamType.Enum,
        ),
        'Theme': serializeParam(
          _theme,
          ParamType.String,
        ),
        'Themeplayer': serializeParam(
          _themeplayer,
          ParamType.DocumentReference,
        ),
        'Redirect': serializeParam(
          _redirect,
          ParamType.String,
        ),
        'vote1': serializeParam(
          _vote1,
          ParamType.int,
        ),
        'vote2': serializeParam(
          _vote2,
          ParamType.int,
        ),
        'vote3': serializeParam(
          _vote3,
          ParamType.int,
        ),
        'vote4': serializeParam(
          _vote4,
          ParamType.int,
        ),
        'vote5': serializeParam(
          _vote5,
          ParamType.int,
        ),
        'votelist': serializeParam(
          _votelist,
          ParamType.int,
          isList: true,
        ),
        'winnerindex': serializeParam(
          _winnerindex,
          ParamType.int,
        ),
        'order': serializeParam(
          _order,
          ParamType.int,
          isList: true,
        ),
        'round': serializeParam(
          _round,
          ParamType.int,
        ),
        'next': serializeParam(
          _next,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static LobbyStruct fromSerializableMap(Map<String, dynamic> data) =>
      LobbyStruct(
        player1: deserializeParam(
          data['Player1'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        player2: deserializeParam(
          data['Player2'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        player3: deserializeParam(
          data['Player3'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        player4: deserializeParam(
          data['Player4'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        player5: deserializeParam(
          data['Player5'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        card1: deserializeParam(
          data['Card1'],
          ParamType.String,
          false,
        ),
        card2: deserializeParam(
          data['Card2'],
          ParamType.String,
          false,
        ),
        card3: deserializeParam(
          data['Card3'],
          ParamType.String,
          false,
        ),
        card4: deserializeParam(
          data['Card4'],
          ParamType.String,
          false,
        ),
        card5: deserializeParam(
          data['Card5'],
          ParamType.String,
          false,
        ),
        answer1: deserializeParam<String>(
          data['Answer1'],
          ParamType.String,
          true,
        ),
        answer2: deserializeParam<String>(
          data['Answer2'],
          ParamType.String,
          true,
        ),
        answer3: deserializeParam<String>(
          data['Answer3'],
          ParamType.String,
          true,
        ),
        answer4: deserializeParam<String>(
          data['Answer4'],
          ParamType.String,
          true,
        ),
        answer5: deserializeParam<String>(
          data['Answer5'],
          ParamType.String,
          true,
        ),
        gameplayers: deserializeParam<DocumentReference>(
          data['Gameplayers'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        gametype: deserializeParam<Gametype>(
          data['Gametype'],
          ParamType.Enum,
          false,
        ),
        theme: deserializeParam(
          data['Theme'],
          ParamType.String,
          false,
        ),
        themeplayer: deserializeParam(
          data['Themeplayer'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        redirect: deserializeParam(
          data['Redirect'],
          ParamType.String,
          false,
        ),
        vote1: deserializeParam(
          data['vote1'],
          ParamType.int,
          false,
        ),
        vote2: deserializeParam(
          data['vote2'],
          ParamType.int,
          false,
        ),
        vote3: deserializeParam(
          data['vote3'],
          ParamType.int,
          false,
        ),
        vote4: deserializeParam(
          data['vote4'],
          ParamType.int,
          false,
        ),
        vote5: deserializeParam(
          data['vote5'],
          ParamType.int,
          false,
        ),
        votelist: deserializeParam<int>(
          data['votelist'],
          ParamType.int,
          true,
        ),
        winnerindex: deserializeParam(
          data['winnerindex'],
          ParamType.int,
          false,
        ),
        order: deserializeParam<int>(
          data['order'],
          ParamType.int,
          true,
        ),
        round: deserializeParam(
          data['round'],
          ParamType.int,
          false,
        ),
        next: deserializeParam(
          data['next'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['lobby'],
        ),
      );

  @override
  String toString() => 'LobbyStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is LobbyStruct &&
        player1 == other.player1 &&
        player2 == other.player2 &&
        player3 == other.player3 &&
        player4 == other.player4 &&
        player5 == other.player5 &&
        card1 == other.card1 &&
        card2 == other.card2 &&
        card3 == other.card3 &&
        card4 == other.card4 &&
        card5 == other.card5 &&
        listEquality.equals(answer1, other.answer1) &&
        listEquality.equals(answer2, other.answer2) &&
        listEquality.equals(answer3, other.answer3) &&
        listEquality.equals(answer4, other.answer4) &&
        listEquality.equals(answer5, other.answer5) &&
        listEquality.equals(gameplayers, other.gameplayers) &&
        gametype == other.gametype &&
        theme == other.theme &&
        themeplayer == other.themeplayer &&
        redirect == other.redirect &&
        vote1 == other.vote1 &&
        vote2 == other.vote2 &&
        vote3 == other.vote3 &&
        vote4 == other.vote4 &&
        vote5 == other.vote5 &&
        listEquality.equals(votelist, other.votelist) &&
        winnerindex == other.winnerindex &&
        listEquality.equals(order, other.order) &&
        round == other.round &&
        next == other.next;
  }

  @override
  int get hashCode => const ListEquality().hash([
        player1,
        player2,
        player3,
        player4,
        player5,
        card1,
        card2,
        card3,
        card4,
        card5,
        answer1,
        answer2,
        answer3,
        answer4,
        answer5,
        gameplayers,
        gametype,
        theme,
        themeplayer,
        redirect,
        vote1,
        vote2,
        vote3,
        vote4,
        vote5,
        votelist,
        winnerindex,
        order,
        round,
        next
      ]);
}

LobbyStruct createLobbyStruct({
  DocumentReference? player1,
  DocumentReference? player2,
  DocumentReference? player3,
  DocumentReference? player4,
  DocumentReference? player5,
  String? card1,
  String? card2,
  String? card3,
  String? card4,
  String? card5,
  Gametype? gametype,
  String? theme,
  DocumentReference? themeplayer,
  String? redirect,
  int? vote1,
  int? vote2,
  int? vote3,
  int? vote4,
  int? vote5,
  int? winnerindex,
  int? round,
  DocumentReference? next,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    LobbyStruct(
      player1: player1,
      player2: player2,
      player3: player3,
      player4: player4,
      player5: player5,
      card1: card1,
      card2: card2,
      card3: card3,
      card4: card4,
      card5: card5,
      gametype: gametype,
      theme: theme,
      themeplayer: themeplayer,
      redirect: redirect,
      vote1: vote1,
      vote2: vote2,
      vote3: vote3,
      vote4: vote4,
      vote5: vote5,
      winnerindex: winnerindex,
      round: round,
      next: next,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

LobbyStruct? updateLobbyStruct(
  LobbyStruct? lobby, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    lobby
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addLobbyStructData(
  Map<String, dynamic> firestoreData,
  LobbyStruct? lobby,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (lobby == null) {
    return;
  }
  if (lobby.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && lobby.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final lobbyData = getLobbyFirestoreData(lobby, forFieldValue);
  final nestedData = lobbyData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = lobby.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getLobbyFirestoreData(
  LobbyStruct? lobby, [
  bool forFieldValue = false,
]) {
  if (lobby == null) {
    return {};
  }
  final firestoreData = mapToFirestore(lobby.toMap());

  // Add any Firestore field values
  mapToFirestore(lobby.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getLobbyListFirestoreData(
  List<LobbyStruct>? lobbys,
) =>
    lobbys?.map((e) => getLobbyFirestoreData(e, true)).toList() ?? [];
