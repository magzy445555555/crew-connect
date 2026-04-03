import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostsRecord extends FirestoreRecord {
  PostsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "heading" field.
  String? _heading;
  String get heading => _heading ?? '';
  bool hasHeading() => _heading != null;

  // "caption" field.
  String? _caption;
  String get caption => _caption ?? '';
  bool hasCaption() => _caption != null;

  // "tagged_users" field.
  List<DocumentReference>? _taggedUsers;
  List<DocumentReference> get taggedUsers => _taggedUsers ?? const [];
  bool hasTaggedUsers() => _taggedUsers != null;

  // "creationdate" field.
  DateTime? _creationdate;
  DateTime? get creationdate => _creationdate;
  bool hasCreationdate() => _creationdate != null;

  // "postreplys" field.
  List<DocumentReference>? _postreplys;
  List<DocumentReference> get postreplys => _postreplys ?? const [];
  bool hasPostreplys() => _postreplys != null;

  // "likedusers" field.
  List<DocumentReference>? _likedusers;
  List<DocumentReference> get likedusers => _likedusers ?? const [];
  bool hasLikedusers() => _likedusers != null;

  // "dislikedusers" field.
  List<DocumentReference>? _dislikedusers;
  List<DocumentReference> get dislikedusers => _dislikedusers ?? const [];
  bool hasDislikedusers() => _dislikedusers != null;

  // "grouptagged" field.
  List<DocumentReference>? _grouptagged;
  List<DocumentReference> get grouptagged => _grouptagged ?? const [];
  bool hasGrouptagged() => _grouptagged != null;

  // "video" field.
  String? _video;
  String get video => _video ?? '';
  bool hasVideo() => _video != null;

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  bool hasInterests() => _interests != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  bool hasCreatedby() => _createdby != null;

  // "grouppost" field.
  DocumentReference? _grouppost;
  DocumentReference? get grouppost => _grouppost;
  bool hasGrouppost() => _grouppost != null;

  // "public" field.
  bool? _public;
  bool get public => _public ?? false;
  bool hasPublic() => _public != null;

  // "repost" field.
  DocumentReference? _repost;
  DocumentReference? get repost => _repost;
  bool hasRepost() => _repost != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "link" field.
  String? _link;
  String get link => _link ?? '';
  bool hasLink() => _link != null;

  void _initializeFields() {
    _image = snapshotData['image'] as String?;
    _heading = snapshotData['heading'] as String?;
    _caption = snapshotData['caption'] as String?;
    _taggedUsers = getDataList(snapshotData['tagged_users']);
    _creationdate = snapshotData['creationdate'] as DateTime?;
    _postreplys = getDataList(snapshotData['postreplys']);
    _likedusers = getDataList(snapshotData['likedusers']);
    _dislikedusers = getDataList(snapshotData['dislikedusers']);
    _grouptagged = getDataList(snapshotData['grouptagged']);
    _video = snapshotData['video'] as String?;
    _interests = getEnumList<Interests>(snapshotData['interests']);
    _createdby = snapshotData['createdby'] as DocumentReference?;
    _grouppost = snapshotData['grouppost'] as DocumentReference?;
    _public = snapshotData['public'] as bool?;
    _repost = snapshotData['repost'] as DocumentReference?;
    _location = snapshotData['location'] as String?;
    _link = snapshotData['link'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('posts');

  static Stream<PostsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PostsRecord.fromSnapshot(s));

  static Future<PostsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PostsRecord.fromSnapshot(s));

  static PostsRecord fromSnapshot(DocumentSnapshot snapshot) => PostsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PostsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PostsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PostsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PostsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPostsRecordData({
  String? image,
  String? heading,
  String? caption,
  DateTime? creationdate,
  String? video,
  DocumentReference? createdby,
  DocumentReference? grouppost,
  bool? public,
  DocumentReference? repost,
  String? location,
  String? link,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'image': image,
      'heading': heading,
      'caption': caption,
      'creationdate': creationdate,
      'video': video,
      'createdby': createdby,
      'grouppost': grouppost,
      'public': public,
      'repost': repost,
      'location': location,
      'link': link,
    }.withoutNulls,
  );

  return firestoreData;
}

class PostsRecordDocumentEquality implements Equality<PostsRecord> {
  const PostsRecordDocumentEquality();

  @override
  bool equals(PostsRecord? e1, PostsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.image == e2?.image &&
        e1?.heading == e2?.heading &&
        e1?.caption == e2?.caption &&
        listEquality.equals(e1?.taggedUsers, e2?.taggedUsers) &&
        e1?.creationdate == e2?.creationdate &&
        listEquality.equals(e1?.postreplys, e2?.postreplys) &&
        listEquality.equals(e1?.likedusers, e2?.likedusers) &&
        listEquality.equals(e1?.dislikedusers, e2?.dislikedusers) &&
        listEquality.equals(e1?.grouptagged, e2?.grouptagged) &&
        e1?.video == e2?.video &&
        listEquality.equals(e1?.interests, e2?.interests) &&
        e1?.createdby == e2?.createdby &&
        e1?.grouppost == e2?.grouppost &&
        e1?.public == e2?.public &&
        e1?.repost == e2?.repost &&
        e1?.location == e2?.location &&
        e1?.link == e2?.link;
  }

  @override
  int hash(PostsRecord? e) => const ListEquality().hash([
        e?.image,
        e?.heading,
        e?.caption,
        e?.taggedUsers,
        e?.creationdate,
        e?.postreplys,
        e?.likedusers,
        e?.dislikedusers,
        e?.grouptagged,
        e?.video,
        e?.interests,
        e?.createdby,
        e?.grouppost,
        e?.public,
        e?.repost,
        e?.location,
        e?.link
      ]);

  @override
  bool isValidKey(Object? o) => o is PostsRecord;
}
