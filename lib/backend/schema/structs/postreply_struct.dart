// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostreplyStruct extends FFFirebaseStruct {
  PostreplyStruct({
    DocumentReference? postid,
    String? comment,
    List<DocumentReference>? likedusers,
    List<DocumentReference>? dislikedusers,
    DateTime? createdat,
    List<DocumentReference>? postreply,
    String? image,
    String? video,
    DocumentReference? createdby,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _postid = postid,
        _comment = comment,
        _likedusers = likedusers,
        _dislikedusers = dislikedusers,
        _createdat = createdat,
        _postreply = postreply,
        _image = image,
        _video = video,
        _createdby = createdby,
        super(firestoreUtilData);

  // "postid" field.
  DocumentReference? _postid;
  DocumentReference? get postid => _postid;
  set postid(DocumentReference? val) => _postid = val;

  bool hasPostid() => _postid != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  set comment(String? val) => _comment = val;

  bool hasComment() => _comment != null;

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

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  set createdat(DateTime? val) => _createdat = val;

  bool hasCreatedat() => _createdat != null;

  // "postreply" field.
  List<DocumentReference>? _postreply;
  List<DocumentReference> get postreply => _postreply ?? const [];
  set postreply(List<DocumentReference>? val) => _postreply = val;

  void updatePostreply(Function(List<DocumentReference>) updateFn) {
    updateFn(_postreply ??= []);
  }

  bool hasPostreply() => _postreply != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "video" field.
  String? _video;
  String get video => _video ?? '';
  set video(String? val) => _video = val;

  bool hasVideo() => _video != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  set createdby(DocumentReference? val) => _createdby = val;

  bool hasCreatedby() => _createdby != null;

  static PostreplyStruct fromMap(Map<String, dynamic> data) => PostreplyStruct(
        postid: data['postid'] as DocumentReference?,
        comment: data['comment'] as String?,
        likedusers: getDataList(data['likedusers']),
        dislikedusers: getDataList(data['dislikedusers']),
        createdat: data['createdat'] as DateTime?,
        postreply: getDataList(data['postreply']),
        image: data['image'] as String?,
        video: data['video'] as String?,
        createdby: data['createdby'] as DocumentReference?,
      );

  static PostreplyStruct? maybeFromMap(dynamic data) => data is Map
      ? PostreplyStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'postid': _postid,
        'comment': _comment,
        'likedusers': _likedusers,
        'dislikedusers': _dislikedusers,
        'createdat': _createdat,
        'postreply': _postreply,
        'image': _image,
        'video': _video,
        'createdby': _createdby,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'postid': serializeParam(
          _postid,
          ParamType.DocumentReference,
        ),
        'comment': serializeParam(
          _comment,
          ParamType.String,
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
        'createdat': serializeParam(
          _createdat,
          ParamType.DateTime,
        ),
        'postreply': serializeParam(
          _postreply,
          ParamType.DocumentReference,
          isList: true,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'video': serializeParam(
          _video,
          ParamType.String,
        ),
        'createdby': serializeParam(
          _createdby,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static PostreplyStruct fromSerializableMap(Map<String, dynamic> data) =>
      PostreplyStruct(
        postid: deserializeParam(
          data['postid'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['posts'],
        ),
        comment: deserializeParam(
          data['comment'],
          ParamType.String,
          false,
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
        createdat: deserializeParam(
          data['createdat'],
          ParamType.DateTime,
          false,
        ),
        postreply: deserializeParam<DocumentReference>(
          data['postreply'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['postreply'],
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        video: deserializeParam(
          data['video'],
          ParamType.String,
          false,
        ),
        createdby: deserializeParam(
          data['createdby'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
      );

  @override
  String toString() => 'PostreplyStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PostreplyStruct &&
        postid == other.postid &&
        comment == other.comment &&
        listEquality.equals(likedusers, other.likedusers) &&
        listEquality.equals(dislikedusers, other.dislikedusers) &&
        createdat == other.createdat &&
        listEquality.equals(postreply, other.postreply) &&
        image == other.image &&
        video == other.video &&
        createdby == other.createdby;
  }

  @override
  int get hashCode => const ListEquality().hash([
        postid,
        comment,
        likedusers,
        dislikedusers,
        createdat,
        postreply,
        image,
        video,
        createdby
      ]);
}

PostreplyStruct createPostreplyStruct({
  DocumentReference? postid,
  String? comment,
  DateTime? createdat,
  String? image,
  String? video,
  DocumentReference? createdby,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PostreplyStruct(
      postid: postid,
      comment: comment,
      createdat: createdat,
      image: image,
      video: video,
      createdby: createdby,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PostreplyStruct? updatePostreplyStruct(
  PostreplyStruct? postreplyStruct, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    postreplyStruct
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPostreplyStructData(
  Map<String, dynamic> firestoreData,
  PostreplyStruct? postreplyStruct,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (postreplyStruct == null) {
    return;
  }
  if (postreplyStruct.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && postreplyStruct.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final postreplyStructData =
      getPostreplyFirestoreData(postreplyStruct, forFieldValue);
  final nestedData =
      postreplyStructData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = postreplyStruct.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPostreplyFirestoreData(
  PostreplyStruct? postreplyStruct, [
  bool forFieldValue = false,
]) {
  if (postreplyStruct == null) {
    return {};
  }
  final firestoreData = mapToFirestore(postreplyStruct.toMap());

  // Add any Firestore field values
  mapToFirestore(postreplyStruct.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPostreplyListFirestoreData(
  List<PostreplyStruct>? postreplyStructs,
) =>
    postreplyStructs?.map((e) => getPostreplyFirestoreData(e, true)).toList() ??
    [];
