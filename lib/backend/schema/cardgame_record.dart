import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CardgameRecord extends FirestoreRecord {
  CardgameRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "xxxoption" field.
  String? _xxxoption;
  String get xxxoption => _xxxoption ?? '';
  bool hasXxxoption() => _xxxoption != null;

  // "card" field.
  String? _card;
  String get card => _card ?? '';
  bool hasCard() => _card != null;

  // "player1" field.
  String? _player1;
  String get player1 => _player1 ?? '';
  bool hasPlayer1() => _player1 != null;

  // "player2" field.
  String? _player2;
  String get player2 => _player2 ?? '';
  bool hasPlayer2() => _player2 != null;

  // "player3" field.
  String? _player3;
  String get player3 => _player3 ?? '';
  bool hasPlayer3() => _player3 != null;

  // "player4" field.
  String? _player4;
  String get player4 => _player4 ?? '';
  bool hasPlayer4() => _player4 != null;

  // "player5" field.
  String? _player5;
  String get player5 => _player5 ?? '';
  bool hasPlayer5() => _player5 != null;

  // "allplayers" field.
  List<String>? _allplayers;
  List<String> get allplayers => _allplayers ?? const [];
  bool hasAllplayers() => _allplayers != null;

  void _initializeFields() {
    _xxxoption = snapshotData['xxxoption'] as String?;
    _card = snapshotData['card'] as String?;
    _player1 = snapshotData['player1'] as String?;
    _player2 = snapshotData['player2'] as String?;
    _player3 = snapshotData['player3'] as String?;
    _player4 = snapshotData['player4'] as String?;
    _player5 = snapshotData['player5'] as String?;
    _allplayers = getDataList(snapshotData['allplayers']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cardgame');

  static Stream<CardgameRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CardgameRecord.fromSnapshot(s));

  static Future<CardgameRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CardgameRecord.fromSnapshot(s));

  static CardgameRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CardgameRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CardgameRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CardgameRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CardgameRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CardgameRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCardgameRecordData({
  String? xxxoption,
  String? card,
  String? player1,
  String? player2,
  String? player3,
  String? player4,
  String? player5,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'xxxoption': xxxoption,
      'card': card,
      'player1': player1,
      'player2': player2,
      'player3': player3,
      'player4': player4,
      'player5': player5,
    }.withoutNulls,
  );

  return firestoreData;
}

class CardgameRecordDocumentEquality implements Equality<CardgameRecord> {
  const CardgameRecordDocumentEquality();

  @override
  bool equals(CardgameRecord? e1, CardgameRecord? e2) {
    const listEquality = ListEquality();
    return e1?.xxxoption == e2?.xxxoption &&
        e1?.card == e2?.card &&
        e1?.player1 == e2?.player1 &&
        e1?.player2 == e2?.player2 &&
        e1?.player3 == e2?.player3 &&
        e1?.player4 == e2?.player4 &&
        e1?.player5 == e2?.player5 &&
        listEquality.equals(e1?.allplayers, e2?.allplayers);
  }

  @override
  int hash(CardgameRecord? e) => const ListEquality().hash([
        e?.xxxoption,
        e?.card,
        e?.player1,
        e?.player2,
        e?.player3,
        e?.player4,
        e?.player5,
        e?.allplayers
      ]);

  @override
  bool isValidKey(Object? o) => o is CardgameRecord;
}
