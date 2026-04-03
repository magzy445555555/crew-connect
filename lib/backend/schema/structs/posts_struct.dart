// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostsStruct extends FFFirebaseStruct {
  PostsStruct({
    String? image,
    String? caption,
    List<DocumentReference>? postreplys,
    List<DocumentReference>? likedusers,
    List<DocumentReference>? dislikedusers,
    String? heading,
    List<DocumentReference>? taggedUsers,
    DateTime? creationdate,
    String? video,
    List<DocumentReference>? grouptagged,
    List<Interests>? interests,
    DocumentReference? createdby,
    DocumentReference? grouppost,
    bool? public,
    DocumentReference? repost,
    String? location,
    String? link,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _image = image,
        _caption = caption,
        _postreplys = postreplys,
        _likedusers = likedusers,
        _dislikedusers = dislikedusers,
        _heading = heading,
        _taggedUsers = taggedUsers,
        _creationdate = creationdate,
        _video = video,
        _grouptagged = grouptagged,
        _interests = interests,
        _createdby = createdby,
        _grouppost = grouppost,
        _public = public,
        _repost = repost,
        _location = location,
        _link = link,
        super(firestoreUtilData);

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "caption" field.
  String? _caption;
  String get caption => _caption ?? '';
  set caption(String? val) => _caption = val;

  bool hasCaption() => _caption != null;

  // "postreplys" field.
  List<DocumentReference>? _postreplys;
  List<DocumentReference> get postreplys => _postreplys ?? const [];
  set postreplys(List<DocumentReference>? val) => _postreplys = val;

  void updatePostreplys(Function(List<DocumentReference>) updateFn) {
    updateFn(_postreplys ??= []);
  }

  bool hasPostreplys() => _postreplys != null;

  // "likedusers" field.
  List<DocumentReference>? _likedusers;
  List<DocumentReference> get likedusers => _likedusers ?? const [];
  set likedusers(List<DocumentReference>? val) => _likedusers = val;

  void updateLikedusers(Function(List<DocumentReference>) updateFn) {
    updateFn(_likedusers ??= []);
  }

  bool hasLikedusers() => _likedusers != null;

  // "dislikedusers" field.
  List<DocumentReference>? _dislikedusers;
  List<DocumentReference> get dislikedusers => _dislikedusers ?? const [];
  set dislikedusers(List<DocumentReference>? val) => _dislikedusers = val;

  void updateDislikedusers(Function(List<DocumentReference>) updateFn) {
    updateFn(_dislikedusers ??= []);
  }

  bool hasDislikedusers() => _dislikedusers != null;

  // "heading" field.
  String? _heading;
  String get heading => _heading ?? '';
  set heading(String? val) => _heading = val;

  bool hasHeading() => _heading != null;

  // "tagged_users" field.
  List<DocumentReference>? _taggedUsers;
  List<DocumentReference> get taggedUsers => _taggedUsers ?? const [];
  set taggedUsers(List<DocumentReference>? val) => _taggedUsers = val;

  void updateTaggedUsers(Function(List<DocumentReference>) updateFn) {
    updateFn(_taggedUsers ??= []);
  }

  bool hasTaggedUsers() => _taggedUsers != null;

  // "creationdate" field.
  DateTime? _creationdate;
  DateTime? get creationdate => _creationdate;
  set creationdate(DateTime? val) => _creationdate = val;

  bool hasCreationdate() => _creationdate != null;

  // "video" field.
  String? _video;
  String get video => _video ?? '';
  set video(String? val) => _video = val;

  bool hasVideo() => _video != null;

  // "grouptagged" field.
  List<DocumentReference>? _grouptagged;
  List<DocumentReference> get grouptagged => _grouptagged ?? const [];
  set grouptagged(List<DocumentReference>? val) => _grouptagged = val;

  void updateGrouptagged(Function(List<DocumentReference>) updateFn) {
    updateFn(_grouptagged ??= []);
  }

  bool hasGrouptagged() => _grouptagged != null;

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  set interests(List<Interests>? val) => _interests = val;

  void updateInterests(Function(List<Interests>) updateFn) {
    updateFn(_interests ??= []);
  }

  bool hasInterests() => _interests != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  set createdby(DocumentReference? val) => _createdby = val;

  bool hasCreatedby() => _createdby != null;

  // "grouppost" field.
  DocumentReference? _grouppost;
  DocumentReference? get grouppost => _grouppost;
  set grouppost(DocumentReference? val) => _grouppost = val;

  bool hasGrouppost() => _grouppost != null;

  // "public" field.
  bool? _public;
  bool get public => _public ?? false;
  set public(bool? val) => _public = val;

  bool hasPublic() => _public != null;

  // "repost" field.
  DocumentReference? _repost;
  DocumentReference? get repost => _repost;
  set repost(DocumentReference? val) => _repost = val;

  bool hasRepost() => _repost != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  set location(String? val) => _location = val;

  bool hasLocation() => _location != null;

  // "link" field.
  String? _link;
  String get link => _link ?? '';
  set link(String? val) => _link = val;

  bool hasLink() => _link != null;

  static PostsStruct fromMap(Map<String, dynamic> data) => PostsStruct(
        image: data['image'] as String?,
        caption: data['caption'] as String?,
        postreplys: getDataList(data['postreplys']),
        likedusers: getDataList(data['likedusers']),
        dislikedusers: getDataList(data['dislikedusers']),
        heading: data['heading'] as String?,
        taggedUsers: getDataList(data['tagged_users']),
        creationdate: data['creationdate'] as DateTime?,
        video: data['video'] as String?,
        grouptagged: getDataList(data['grouptagged']),
        interests: getEnumList<Interests>(data['interests']),
        createdby: data['createdby'] as DocumentReference?,
        grouppost: data['grouppost'] as DocumentReference?,
        public: data['public'] as bool?,
        repost: data['repost'] as DocumentReference?,
        location: data['location'] as String?,
        link: data['link'] as String?,
      );

  static PostsStruct? maybeFromMap(dynamic data) =>
      data is Map ? PostsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'image': _image,
        'caption': _caption,
        'postreplys': _postreplys,
        'likedusers': _likedusers,
        'dislikedusers': _dislikedusers,
        'heading': _heading,
        'tagged_users': _taggedUsers,
        'creationdate': _creationdate,
        'video': _video,
        'grouptagged': _grouptagged,
        'interests': _interests?.map((e) => e.serialize()).toList(),
        'createdby': _createdby,
        'grouppost': _grouppost,
        'public': _public,
        'repost': _repost,
        'location': _location,
        'link': _link,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'caption': serializeParam(
          _caption,
          ParamType.String,
        ),
        'postreplys': serializeParam(
          _postreplys,
          ParamType.DocumentReference,
          isList: true,
        ),
        'likedusers': serializeParam(
          _likedusers,
          ParamType.DocumentReference,
          isList: true,
        ),
        'dislikedusers': serializeParam(
          _dislikedusers,
          ParamType.DocumentReference,
          isList: true,
        ),
        'heading': serializeParam(
          _heading,
          ParamType.String,
        ),
        'tagged_users': serializeParam(
          _taggedUsers,
          ParamType.DocumentReference,
          isList: true,
        ),
        'creationdate': serializeParam(
          _creationdate,
          ParamType.DateTime,
        ),
        'video': serializeParam(
          _video,
          ParamType.String,
        ),
        'grouptagged': serializeParam(
          _grouptagged,
          ParamType.DocumentReference,
          isList: true,
        ),
        'interests': serializeParam(
          _interests,
          ParamType.Enum,
          isList: true,
        ),
        'createdby': serializeParam(
          _createdby,
          ParamType.DocumentReference,
        ),
        'grouppost': serializeParam(
          _grouppost,
          ParamType.DocumentReference,
        ),
        'public': serializeParam(
          _public,
          ParamType.bool,
        ),
        'repost': serializeParam(
          _repost,
          ParamType.DocumentReference,
        ),
        'location': serializeParam(
          _location,
          ParamType.String,
        ),
        'link': serializeParam(
          _link,
          ParamType.String,
        ),
      }.withoutNulls;

  static PostsStruct fromSerializableMap(Map<String, dynamic> data) =>
      PostsStruct(
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        caption: deserializeParam(
          data['caption'],
          ParamType.String,
          false,
        ),
        postreplys: deserializeParam<DocumentReference>(
          data['postreplys'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['postreply'],
        ),
        likedusers: deserializeParam<DocumentReference>(
          data['likedusers'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        dislikedusers: deserializeParam<DocumentReference>(
          data['dislikedusers'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        heading: deserializeParam(
          data['heading'],
          ParamType.String,
          false,
        ),
        taggedUsers: deserializeParam<DocumentReference>(
          data['tagged_users'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        creationdate: deserializeParam(
          data['creationdate'],
          ParamType.DateTime,
          false,
        ),
        video: deserializeParam(
          data['video'],
          ParamType.String,
          false,
        ),
        grouptagged: deserializeParam<DocumentReference>(
          data['grouptagged'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['group'],
        ),
        interests: deserializeParam<Interests>(
          data['interests'],
          ParamType.Enum,
          true,
        ),
        createdby: deserializeParam(
          data['createdby'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        grouppost: deserializeParam(
          data['grouppost'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['group'],
        ),
        public: deserializeParam(
          data['public'],
          ParamType.bool,
          false,
        ),
        repost: deserializeParam(
          data['repost'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['posts'],
        ),
        location: deserializeParam(
          data['location'],
          ParamType.String,
          false,
        ),
        link: deserializeParam(
          data['link'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PostsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PostsStruct &&
        image == other.image &&
        caption == other.caption &&
        listEquality.equals(postreplys, other.postreplys) &&
        listEquality.equals(likedusers, other.likedusers) &&
        listEquality.equals(dislikedusers, other.dislikedusers) &&
        heading == other.heading &&
        listEquality.equals(taggedUsers, other.taggedUsers) &&
        creationdate == other.creationdate &&
        video == other.video &&
        listEquality.equals(grouptagged, other.grouptagged) &&
        listEquality.equals(interests, other.interests) &&
        createdby == other.createdby &&
        grouppost == other.grouppost &&
        public == other.public &&
        repost == other.repost &&
        location == other.location &&
        link == other.link;
  }

  @override
  int get hashCode => const ListEquality().hash([
        image,
        caption,
        postreplys,
        likedusers,
        dislikedusers,
        heading,
        taggedUsers,
        creationdate,
        video,
        grouptagged,
        interests,
        createdby,
        grouppost,
        public,
        repost,
        location,
        link
      ]);
}

PostsStruct createPostsStruct({
  String? image,
  String? caption,
  String? heading,
  DateTime? creationdate,
  String? video,
  DocumentReference? createdby,
  DocumentReference? grouppost,
  bool? public,
  DocumentReference? repost,
  String? location,
  String? link,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PostsStruct(
      image: image,
      caption: caption,
      heading: heading,
      creationdate: creationdate,
      video: video,
      createdby: createdby,
      grouppost: grouppost,
      public: public,
      repost: repost,
      location: location,
      link: link,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PostsStruct? updatePostsStruct(
  PostsStruct? posts, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    posts
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPostsStructData(
  Map<String, dynamic> firestoreData,
  PostsStruct? posts,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (posts == null) {
    return;
  }
  if (posts.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && posts.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final postsData = getPostsFirestoreData(posts, forFieldValue);
  final nestedData = postsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = posts.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPostsFirestoreData(
  PostsStruct? posts, [
  bool forFieldValue = false,
]) {
  if (posts == null) {
    return {};
  }
  final firestoreData = mapToFirestore(posts.toMap());

  // Add any Firestore field values
  mapToFirestore(posts.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPostsListFirestoreData(
  List<PostsStruct>? postss,
) =>
    postss?.map((e) => getPostsFirestoreData(e, true)).toList() ?? [];
