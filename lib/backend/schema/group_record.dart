import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GroupRecord extends FirestoreRecord {
  GroupRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "banner" field.
  String? _banner;
  String get banner => _banner ?? '';
  bool hasBanner() => _banner != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  bool hasImages() => _images != null;

  // "members" field.
  List<DocumentReference>? _members;
  List<DocumentReference> get members => _members ?? const [];
  bool hasMembers() => _members != null;

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  bool hasInterests() => _interests != null;

  // "events" field.
  List<DocumentReference>? _events;
  List<DocumentReference> get events => _events ?? const [];
  bool hasEvents() => _events != null;

  // "registration" field.
  Registration? _registration;
  Registration? get registration => _registration;
  bool hasRegistration() => _registration != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  bool hasCreatedat() => _createdat != null;

  // "admin" field.
  List<DocumentReference>? _admin;
  List<DocumentReference> get admin => _admin ?? const [];
  bool hasAdmin() => _admin != null;

  // "grouprequests" field.
  List<DocumentReference>? _grouprequests;
  List<DocumentReference> get grouprequests => _grouprequests ?? const [];
  bool hasGrouprequests() => _grouprequests != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  bool hasCreatedby() => _createdby != null;

  // "post" field.
  List<DocumentReference>? _post;
  List<DocumentReference> get post => _post ?? const [];
  bool hasPost() => _post != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _city = snapshotData['city'] as String?;
    _description = snapshotData['description'] as String?;
    _banner = snapshotData['banner'] as String?;
    _images = getDataList(snapshotData['images']);
    _members = getDataList(snapshotData['members']);
    _interests = getEnumList<Interests>(snapshotData['interests']);
    _events = getDataList(snapshotData['events']);
    _registration = snapshotData['registration'] is Registration
        ? snapshotData['registration']
        : deserializeEnum<Registration>(snapshotData['registration']);
    _createdat = snapshotData['createdat'] as DateTime?;
    _admin = getDataList(snapshotData['admin']);
    _grouprequests = getDataList(snapshotData['grouprequests']);
    _createdby = snapshotData['createdby'] as DocumentReference?;
    _post = getDataList(snapshotData['post']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('group');

  static Stream<GroupRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GroupRecord.fromSnapshot(s));

  static Future<GroupRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GroupRecord.fromSnapshot(s));

  static GroupRecord fromSnapshot(DocumentSnapshot snapshot) => GroupRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GroupRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GroupRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GroupRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GroupRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createGroupRecordData({
  String? name,
  String? city,
  String? description,
  String? banner,
  Registration? registration,
  DateTime? createdat,
  DocumentReference? createdby,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'city': city,
      'description': description,
      'banner': banner,
      'registration': registration,
      'createdat': createdat,
      'createdby': createdby,
    }.withoutNulls,
  );

  return firestoreData;
}

class GroupRecordDocumentEquality implements Equality<GroupRecord> {
  const GroupRecordDocumentEquality();

  @override
  bool equals(GroupRecord? e1, GroupRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.city == e2?.city &&
        e1?.description == e2?.description &&
        e1?.banner == e2?.banner &&
        listEquality.equals(e1?.images, e2?.images) &&
        listEquality.equals(e1?.members, e2?.members) &&
        listEquality.equals(e1?.interests, e2?.interests) &&
        listEquality.equals(e1?.events, e2?.events) &&
        e1?.registration == e2?.registration &&
        e1?.createdat == e2?.createdat &&
        listEquality.equals(e1?.admin, e2?.admin) &&
        listEquality.equals(e1?.grouprequests, e2?.grouprequests) &&
        e1?.createdby == e2?.createdby &&
        listEquality.equals(e1?.post, e2?.post);
  }

  @override
  int hash(GroupRecord? e) => const ListEquality().hash([
        e?.name,
        e?.city,
        e?.description,
        e?.banner,
        e?.images,
        e?.members,
        e?.interests,
        e?.events,
        e?.registration,
        e?.createdat,
        e?.admin,
        e?.grouprequests,
        e?.createdby,
        e?.post
      ]);

  @override
  bool isValidKey(Object? o) => o is GroupRecord;
}
