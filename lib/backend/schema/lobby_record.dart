import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LobbyRecord extends FirestoreRecord {
  LobbyRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Player1" field.
  DocumentReference? _player1;
  DocumentReference? get player1 => _player1;
  bool hasPlayer1() => _player1 != null;

  // "Player2" field.
  DocumentReference? _player2;
  DocumentReference? get player2 => _player2;
  bool hasPlayer2() => _player2 != null;

  // "Player3" field.
  DocumentReference? _player3;
  DocumentReference? get player3 => _player3;
  bool hasPlayer3() => _player3 != null;

  // "Player4" field.
  DocumentReference? _player4;
  DocumentReference? get player4 => _player4;
  bool hasPlayer4() => _player4 != null;

  // "Player5" field.
  DocumentReference? _player5;
  DocumentReference? get player5 => _player5;
  bool hasPlayer5() => _player5 != null;

  // "Card1" field.
  String? _card1;
  String get card1 => _card1 ?? '';
  bool hasCard1() => _card1 != null;

  // "Card2" field.
  String? _card2;
  String get card2 => _card2 ?? '';
  bool hasCard2() => _card2 != null;

  // "Card3" field.
  String? _card3;
  String get card3 => _card3 ?? '';
  bool hasCard3() => _card3 != null;

  // "Card4" field.
  String? _card4;
  String get card4 => _card4 ?? '';
  bool hasCard4() => _card4 != null;

  // "Card5" field.
  String? _card5;
  String get card5 => _card5 ?? '';
  bool hasCard5() => _card5 != null;

  // "Answer1" field.
  List<String>? _answer1;
  List<String> get answer1 => _answer1 ?? const [];
  bool hasAnswer1() => _answer1 != null;

  // "Answer2" field.
  List<String>? _answer2;
  List<String> get answer2 => _answer2 ?? const [];
  bool hasAnswer2() => _answer2 != null;

  // "Answer3" field.
  List<String>? _answer3;
  List<String> get answer3 => _answer3 ?? const [];
  bool hasAnswer3() => _answer3 != null;

  // "Amswer4" field.
  List<String>? _amswer4;
  List<String> get amswer4 => _amswer4 ?? const [];
  bool hasAmswer4() => _amswer4 != null;

  // "Amswer5" field.
  List<String>? _amswer5;
  List<String> get amswer5 => _amswer5 ?? const [];
  bool hasAmswer5() => _amswer5 != null;

  // "Gameplayers" field.
  List<DocumentReference>? _gameplayers;
  List<DocumentReference> get gameplayers => _gameplayers ?? const [];
  bool hasGameplayers() => _gameplayers != null;

  // "Gametype" field.
  Gametype? _gametype;
  Gametype? get gametype => _gametype;
  bool hasGametype() => _gametype != null;

  // "theme" field.
  String? _theme;
  String get theme => _theme ?? '';
  bool hasTheme() => _theme != null;

  // "themeplayer" field.
  DocumentReference? _themeplayer;
  DocumentReference? get themeplayer => _themeplayer;
  bool hasThemeplayer() => _themeplayer != null;

  // "Redirect" field.
  String? _redirect;
  String get redirect => _redirect ?? '';
  bool hasRedirect() => _redirect != null;

  // "vote1" field.
  int? _vote1;
  int get vote1 => _vote1 ?? 0;
  bool hasVote1() => _vote1 != null;

  // "vote2" field.
  int? _vote2;
  int get vote2 => _vote2 ?? 0;
  bool hasVote2() => _vote2 != null;

  // "vote3" field.
  int? _vote3;
  int get vote3 => _vote3 ?? 0;
  bool hasVote3() => _vote3 != null;

  // "vote4" field.
  int? _vote4;
  int get vote4 => _vote4 ?? 0;
  bool hasVote4() => _vote4 != null;

  // "vote5" field.
  int? _vote5;
  int get vote5 => _vote5 ?? 0;
  bool hasVote5() => _vote5 != null;

  // "votelist" field.
  List<int>? _votelist;
  List<int> get votelist => _votelist ?? const [];
  bool hasVotelist() => _votelist != null;

  // "winnerindex" field.
  int? _winnerindex;
  int get winnerindex => _winnerindex ?? 0;
  bool hasWinnerindex() => _winnerindex != null;

  // "order" field.
  List<int>? _order;
  List<int> get order => _order ?? const [];
  bool hasOrder() => _order != null;

  // "round" field.
  int? _round;
  int get round => _round ?? 0;
  bool hasRound() => _round != null;

  // "next" field.
  DocumentReference? _next;
  DocumentReference? get next => _next;
  bool hasNext() => _next != null;

  void _initializeFields() {
    _player1 = snapshotData['Player1'] as DocumentReference?;
    _player2 = snapshotData['Player2'] as DocumentReference?;
    _player3 = snapshotData['Player3'] as DocumentReference?;
    _player4 = snapshotData['Player4'] as DocumentReference?;
    _player5 = snapshotData['Player5'] as DocumentReference?;
    _card1 = snapshotData['Card1'] as String?;
    _card2 = snapshotData['Card2'] as String?;
    _card3 = snapshotData['Card3'] as String?;
    _card4 = snapshotData['Card4'] as String?;
    _card5 = snapshotData['Card5'] as String?;
    _answer1 = getDataList(snapshotData['Answer1']);
    _answer2 = getDataList(snapshotData['Answer2']);
    _answer3 = getDataList(snapshotData['Answer3']);
    _amswer4 = getDataList(snapshotData['Amswer4']);
    _amswer5 = getDataList(snapshotData['Amswer5']);
    _gameplayers = getDataList(snapshotData['Gameplayers']);
    _gametype = snapshotData['Gametype'] is Gametype
        ? snapshotData['Gametype']
        : deserializeEnum<Gametype>(snapshotData['Gametype']);
    _theme = snapshotData['theme'] as String?;
    _themeplayer = snapshotData['themeplayer'] as DocumentReference?;
    _redirect = snapshotData['Redirect'] as String?;
    _vote1 = castToType<int>(snapshotData['vote1']);
    _vote2 = castToType<int>(snapshotData['vote2']);
    _vote3 = castToType<int>(snapshotData['vote3']);
    _vote4 = castToType<int>(snapshotData['vote4']);
    _vote5 = castToType<int>(snapshotData['vote5']);
    _votelist = getDataList(snapshotData['votelist']);
    _winnerindex = castToType<int>(snapshotData['winnerindex']);
    _order = getDataList(snapshotData['order']);
    _round = castToType<int>(snapshotData['round']);
    _next = snapshotData['next'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('lobby');

  static Stream<LobbyRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LobbyRecord.fromSnapshot(s));

  static Future<LobbyRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LobbyRecord.fromSnapshot(s));

  static LobbyRecord fromSnapshot(DocumentSnapshot snapshot) => LobbyRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LobbyRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LobbyRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LobbyRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LobbyRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLobbyRecordData({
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
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Player1': player1,
      'Player2': player2,
      'Player3': player3,
      'Player4': player4,
      'Player5': player5,
      'Card1': card1,
      'Card2': card2,
      'Card3': card3,
      'Card4': card4,
      'Card5': card5,
      'Gametype': gametype,
      'theme': theme,
      'themeplayer': themeplayer,
      'Redirect': redirect,
      'vote1': vote1,
      'vote2': vote2,
      'vote3': vote3,
      'vote4': vote4,
      'vote5': vote5,
      'winnerindex': winnerindex,
      'round': round,
      'next': next,
    }.withoutNulls,
  );

  return firestoreData;
}

class LobbyRecordDocumentEquality implements Equality<LobbyRecord> {
  const LobbyRecordDocumentEquality();

  @override
  bool equals(LobbyRecord? e1, LobbyRecord? e2) {
    const listEquality = ListEquality();
    return e1?.player1 == e2?.player1 &&
        e1?.player2 == e2?.player2 &&
        e1?.player3 == e2?.player3 &&
        e1?.player4 == e2?.player4 &&
        e1?.player5 == e2?.player5 &&
        e1?.card1 == e2?.card1 &&
        e1?.card2 == e2?.card2 &&
        e1?.card3 == e2?.card3 &&
        e1?.card4 == e2?.card4 &&
        e1?.card5 == e2?.card5 &&
        listEquality.equals(e1?.answer1, e2?.answer1) &&
        listEquality.equals(e1?.answer2, e2?.answer2) &&
        listEquality.equals(e1?.answer3, e2?.answer3) &&
        listEquality.equals(e1?.amswer4, e2?.amswer4) &&
        listEquality.equals(e1?.amswer5, e2?.amswer5) &&
        listEquality.equals(e1?.gameplayers, e2?.gameplayers) &&
        e1?.gametype == e2?.gametype &&
        e1?.theme == e2?.theme &&
        e1?.themeplayer == e2?.themeplayer &&
        e1?.redirect == e2?.redirect &&
        e1?.vote1 == e2?.vote1 &&
        e1?.vote2 == e2?.vote2 &&
        e1?.vote3 == e2?.vote3 &&
        e1?.vote4 == e2?.vote4 &&
        e1?.vote5 == e2?.vote5 &&
        listEquality.equals(e1?.votelist, e2?.votelist) &&
        e1?.winnerindex == e2?.winnerindex &&
        listEquality.equals(e1?.order, e2?.order) &&
        e1?.round == e2?.round &&
        e1?.next == e2?.next;
  }

  @override
  int hash(LobbyRecord? e) => const ListEquality().hash([
        e?.player1,
        e?.player2,
        e?.player3,
        e?.player4,
        e?.player5,
        e?.card1,
        e?.card2,
        e?.card3,
        e?.card4,
        e?.card5,
        e?.answer1,
        e?.answer2,
        e?.answer3,
        e?.amswer4,
        e?.amswer5,
        e?.gameplayers,
        e?.gametype,
        e?.theme,
        e?.themeplayer,
        e?.redirect,
        e?.vote1,
        e?.vote2,
        e?.vote3,
        e?.vote4,
        e?.vote5,
        e?.votelist,
        e?.winnerindex,
        e?.order,
        e?.round,
        e?.next
      ]);

  @override
  bool isValidKey(Object? o) => o is LobbyRecord;
}
