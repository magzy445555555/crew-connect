import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HelpRecord extends FirestoreRecord {
  HelpRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "helpwanted" field.
  String? _helpwanted;
  String get helpwanted => _helpwanted ?? '';
  bool hasHelpwanted() => _helpwanted != null;

  // "skillsoffered" field.
  List<String>? _skillsoffered;
  List<String> get skillsoffered => _skillsoffered ?? const [];
  bool hasSkillsoffered() => _skillsoffered != null;

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  bool hasInterests() => _interests != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  bool hasCreatedby() => _createdby != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  bool hasCreatedat() => _createdat != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  bool hasImages() => _images != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "swaps" field.
  List<Swaps>? _swaps;
  List<Swaps> get swaps => _swaps ?? const [];
  bool hasSwaps() => _swaps != null;

  // "timeframe" field.
  String? _timeframe;
  String get timeframe => _timeframe ?? '';
  bool hasTimeframe() => _timeframe != null;

  // "topad" field.
  bool? _topad;
  bool get topad => _topad ?? false;
  bool hasTopad() => _topad != null;

  // "maxvis" field.
  bool? _maxvis;
  bool get maxvis => _maxvis ?? false;
  bool hasMaxvis() => _maxvis != null;

  void _initializeFields() {
    _helpwanted = snapshotData['helpwanted'] as String?;
    _skillsoffered = getDataList(snapshotData['skillsoffered']);
    _interests = getEnumList<Interests>(snapshotData['interests']);
    _city = snapshotData['city'] as String?;
    _createdby = snapshotData['createdby'] as DocumentReference?;
    _createdat = snapshotData['createdat'] as DateTime?;
    _images = getDataList(snapshotData['images']);
    _description = snapshotData['description'] as String?;
    _swaps = getEnumList<Swaps>(snapshotData['swaps']);
    _timeframe = snapshotData['timeframe'] as String?;
    _topad = snapshotData['topad'] as bool?;
    _maxvis = snapshotData['maxvis'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('help');

  static Stream<HelpRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HelpRecord.fromSnapshot(s));

  static Future<HelpRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HelpRecord.fromSnapshot(s));

  static HelpRecord fromSnapshot(DocumentSnapshot snapshot) => HelpRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HelpRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HelpRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HelpRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HelpRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createHelpRecordData({
  String? helpwanted,
  String? city,
  DocumentReference? createdby,
  DateTime? createdat,
  String? description,
  String? timeframe,
  bool? topad,
  bool? maxvis,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'helpwanted': helpwanted,
      'city': city,
      'createdby': createdby,
      'createdat': createdat,
      'description': description,
      'timeframe': timeframe,
      'topad': topad,
      'maxvis': maxvis,
    }.withoutNulls,
  );

  return firestoreData;
}

class HelpRecordDocumentEquality implements Equality<HelpRecord> {
  const HelpRecordDocumentEquality();

  @override
  bool equals(HelpRecord? e1, HelpRecord? e2) {
    const listEquality = ListEquality();
    return e1?.helpwanted == e2?.helpwanted &&
        listEquality.equals(e1?.skillsoffered, e2?.skillsoffered) &&
        listEquality.equals(e1?.interests, e2?.interests) &&
        e1?.city == e2?.city &&
        e1?.createdby == e2?.createdby &&
        e1?.createdat == e2?.createdat &&
        listEquality.equals(e1?.images, e2?.images) &&
        e1?.description == e2?.description &&
        listEquality.equals(e1?.swaps, e2?.swaps) &&
        e1?.timeframe == e2?.timeframe &&
        e1?.topad == e2?.topad &&
        e1?.maxvis == e2?.maxvis;
  }

  @override
  int hash(HelpRecord? e) => const ListEquality().hash([
        e?.helpwanted,
        e?.skillsoffered,
        e?.interests,
        e?.city,
        e?.createdby,
        e?.createdat,
        e?.images,
        e?.description,
        e?.swaps,
        e?.timeframe,
        e?.topad,
        e?.maxvis
      ]);

  @override
  bool isValidKey(Object? o) => o is HelpRecord;
}
