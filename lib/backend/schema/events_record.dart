import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventsRecord extends FirestoreRecord {
  EventsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "admission" field.
  int? _admission;
  int get admission => _admission ?? 0;
  bool hasAdmission() => _admission != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  bool hasAddress() => _address != null;

  // "attendees" field.
  List<DocumentReference>? _attendees;
  List<DocumentReference> get attendees => _attendees ?? const [];
  bool hasAttendees() => _attendees != null;

  // "banner" field.
  String? _banner;
  String get banner => _banner ?? '';
  bool hasBanner() => _banner != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  bool hasImages() => _images != null;

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  bool hasInterests() => _interests != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  // "groups" field.
  List<DocumentReference>? _groups;
  List<DocumentReference> get groups => _groups ?? const [];
  bool hasGroups() => _groups != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  bool hasCreatedby() => _createdby != null;

  // "isfree" field.
  bool? _isfree;
  bool get isfree => _isfree ?? false;
  bool hasIsfree() => _isfree != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _description = snapshotData['description'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _admission = castToType<int>(snapshotData['admission']);
    _address = snapshotData['address'] as String?;
    _attendees = getDataList(snapshotData['attendees']);
    _banner = snapshotData['banner'] as String?;
    _images = getDataList(snapshotData['images']);
    _interests = getEnumList<Interests>(snapshotData['interests']);
    _city = snapshotData['city'] as String?;
    _groups = getDataList(snapshotData['groups']);
    _createdby = snapshotData['createdby'] as DocumentReference?;
    _isfree = snapshotData['isfree'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('events');

  static Stream<EventsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventsRecord.fromSnapshot(s));

  static Future<EventsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventsRecord.fromSnapshot(s));

  static EventsRecord fromSnapshot(DocumentSnapshot snapshot) => EventsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEventsRecordData({
  String? name,
  String? description,
  DateTime? date,
  int? admission,
  String? address,
  String? banner,
  String? city,
  DocumentReference? createdby,
  bool? isfree,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'description': description,
      'date': date,
      'admission': admission,
      'address': address,
      'banner': banner,
      'city': city,
      'createdby': createdby,
      'isfree': isfree,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventsRecordDocumentEquality implements Equality<EventsRecord> {
  const EventsRecordDocumentEquality();

  @override
  bool equals(EventsRecord? e1, EventsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.date == e2?.date &&
        e1?.admission == e2?.admission &&
        e1?.address == e2?.address &&
        listEquality.equals(e1?.attendees, e2?.attendees) &&
        e1?.banner == e2?.banner &&
        listEquality.equals(e1?.images, e2?.images) &&
        listEquality.equals(e1?.interests, e2?.interests) &&
        e1?.city == e2?.city &&
        listEquality.equals(e1?.groups, e2?.groups) &&
        e1?.createdby == e2?.createdby &&
        e1?.isfree == e2?.isfree;
  }

  @override
  int hash(EventsRecord? e) => const ListEquality().hash([
        e?.name,
        e?.description,
        e?.date,
        e?.admission,
        e?.address,
        e?.attendees,
        e?.banner,
        e?.images,
        e?.interests,
        e?.city,
        e?.groups,
        e?.createdby,
        e?.isfree
      ]);

  @override
  bool isValidKey(Object? o) => o is EventsRecord;
}
