import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InterestsRecord extends FirestoreRecord {
  InterestsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  Interests? _name;
  Interests? get name => _name;
  bool hasName() => _name != null;

  // "banner" field.
  String? _banner;
  String get banner => _banner ?? '';
  bool hasBanner() => _banner != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  bool hasImages() => _images != null;

  // "usersinto" field.
  List<DocumentReference>? _usersinto;
  List<DocumentReference> get usersinto => _usersinto ?? const [];
  bool hasUsersinto() => _usersinto != null;

  // "groups" field.
  List<DocumentReference>? _groups;
  List<DocumentReference> get groups => _groups ?? const [];
  bool hasGroups() => _groups != null;

  // "events" field.
  List<DocumentReference>? _events;
  List<DocumentReference> get events => _events ?? const [];
  bool hasEvents() => _events != null;

  // "masters" field.
  List<DocumentReference>? _masters;
  List<DocumentReference> get masters => _masters ?? const [];
  bool hasMasters() => _masters != null;

  // "skill" field.
  Skill? _skill;
  Skill? get skill => _skill;
  bool hasSkill() => _skill != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  void _initializeFields() {
    _name = snapshotData['name'] is Interests
        ? snapshotData['name']
        : deserializeEnum<Interests>(snapshotData['name']);
    _banner = snapshotData['banner'] as String?;
    _images = getDataList(snapshotData['images']);
    _usersinto = getDataList(snapshotData['usersinto']);
    _groups = getDataList(snapshotData['groups']);
    _events = getDataList(snapshotData['events']);
    _masters = getDataList(snapshotData['masters']);
    _skill = snapshotData['skill'] is Skill
        ? snapshotData['skill']
        : deserializeEnum<Skill>(snapshotData['skill']);
    _user = snapshotData['user'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('interests');

  static Stream<InterestsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => InterestsRecord.fromSnapshot(s));

  static Future<InterestsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => InterestsRecord.fromSnapshot(s));

  static InterestsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      InterestsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static InterestsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      InterestsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'InterestsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is InterestsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createInterestsRecordData({
  Interests? name,
  String? banner,
  Skill? skill,
  DocumentReference? user,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'banner': banner,
      'skill': skill,
      'user': user,
    }.withoutNulls,
  );

  return firestoreData;
}

class InterestsRecordDocumentEquality implements Equality<InterestsRecord> {
  const InterestsRecordDocumentEquality();

  @override
  bool equals(InterestsRecord? e1, InterestsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.banner == e2?.banner &&
        listEquality.equals(e1?.images, e2?.images) &&
        listEquality.equals(e1?.usersinto, e2?.usersinto) &&
        listEquality.equals(e1?.groups, e2?.groups) &&
        listEquality.equals(e1?.events, e2?.events) &&
        listEquality.equals(e1?.masters, e2?.masters) &&
        e1?.skill == e2?.skill &&
        e1?.user == e2?.user;
  }

  @override
  int hash(InterestsRecord? e) => const ListEquality().hash([
        e?.name,
        e?.banner,
        e?.images,
        e?.usersinto,
        e?.groups,
        e?.events,
        e?.masters,
        e?.skill,
        e?.user
      ]);

  @override
  bool isValidKey(Object? o) => o is InterestsRecord;
}
