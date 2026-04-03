import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostreplyRecord extends FirestoreRecord {
  PostreplyRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "postid" field.
  DocumentReference? _postid;
  DocumentReference? get postid => _postid;
  bool hasPostid() => _postid != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "likedusers" field.
  List<DocumentReference>? _likedusers;
  List<DocumentReference> get likedusers => _likedusers ?? const [];
  bool hasLikedusers() => _likedusers != null;

  // "dislikeusers" field.
  List<DocumentReference>? _dislikeusers;
  List<DocumentReference> get dislikeusers => _dislikeusers ?? const [];
  bool hasDislikeusers() => _dislikeusers != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  bool hasCreatedat() => _createdat != null;

  // "postreply" field.
  List<DocumentReference>? _postreply;
  List<DocumentReference> get postreply => _postreply ?? const [];
  bool hasPostreply() => _postreply != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "video" field.
  String? _video;
  String get video => _video ?? '';
  bool hasVideo() => _video != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  bool hasCreatedby() => _createdby != null;

  void _initializeFields() {
    _postid = snapshotData['postid'] as DocumentReference?;
    _comment = snapshotData['comment'] as String?;
    _likedusers = getDataList(snapshotData['likedusers']);
    _dislikeusers = getDataList(snapshotData['dislikeusers']);
    _createdat = snapshotData['createdat'] as DateTime?;
    _postreply = getDataList(snapshotData['postreply']);
    _image = snapshotData['image'] as String?;
    _video = snapshotData['video'] as String?;
    _createdby = snapshotData['createdby'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('postreply');

  static Stream<PostreplyRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PostreplyRecord.fromSnapshot(s));

  static Future<PostreplyRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PostreplyRecord.fromSnapshot(s));

  static PostreplyRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PostreplyRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PostreplyRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PostreplyRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PostreplyRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PostreplyRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPostreplyRecordData({
  DocumentReference? postid,
  String? comment,
  DateTime? createdat,
  String? image,
  String? video,
  DocumentReference? createdby,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'postid': postid,
      'comment': comment,
      'createdat': createdat,
      'image': image,
      'video': video,
      'createdby': createdby,
    }.withoutNulls,
  );

  return firestoreData;
}

class PostreplyRecordDocumentEquality implements Equality<PostreplyRecord> {
  const PostreplyRecordDocumentEquality();

  @override
  bool equals(PostreplyRecord? e1, PostreplyRecord? e2) {
    const listEquality = ListEquality();
    return e1?.postid == e2?.postid &&
        e1?.comment == e2?.comment &&
        listEquality.equals(e1?.likedusers, e2?.likedusers) &&
        listEquality.equals(e1?.dislikeusers, e2?.dislikeusers) &&
        e1?.createdat == e2?.createdat &&
        listEquality.equals(e1?.postreply, e2?.postreply) &&
        e1?.image == e2?.image &&
        e1?.video == e2?.video &&
        e1?.createdby == e2?.createdby;
  }

  @override
  int hash(PostreplyRecord? e) => const ListEquality().hash([
        e?.postid,
        e?.comment,
        e?.likedusers,
        e?.dislikeusers,
        e?.createdat,
        e?.postreply,
        e?.image,
        e?.video,
        e?.createdby
      ]);

  @override
  bool isValidKey(Object? o) => o is PostreplyRecord;
}
