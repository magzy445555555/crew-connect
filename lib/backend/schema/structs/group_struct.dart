// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GroupStruct extends FFFirebaseStruct {
  GroupStruct({
    String? name,
    String? city,
    String? description,
    List<DocumentReference>? members,
    String? banner,
    List<String>? images,
    Registration? registration,
    List<Interests>? interests,
    DateTime? createdat,
    List<DocumentReference>? events,
    List<DocumentReference>? admin,
    List<DocumentReference>? grouprequests,
    DocumentReference? createdby,
    List<DocumentReference>? post,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _city = city,
        _description = description,
        _members = members,
        _banner = banner,
        _images = images,
        _registration = registration,
        _interests = interests,
        _createdat = createdat,
        _events = events,
        _admin = admin,
        _grouprequests = grouprequests,
        _createdby = createdby,
        _post = post,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "members" field.
  List<DocumentReference>? _members;
  List<DocumentReference> get members => _members ?? const [];
  set members(List<DocumentReference>? val) => _members = val;

  void updateMembers(Function(List<DocumentReference>) updateFn) {
    updateFn(_members ??= []);
  }

  bool hasMembers() => _members != null;

  // "banner" field.
  String? _banner;
  String get banner => _banner ?? '';
  set banner(String? val) => _banner = val;

  bool hasBanner() => _banner != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  set images(List<String>? val) => _images = val;

  void updateImages(Function(List<String>) updateFn) {
    updateFn(_images ??= []);
  }

  bool hasImages() => _images != null;

  // "registration" field.
  Registration? _registration;
  Registration? get registration => _registration;
  set registration(Registration? val) => _registration = val;

  bool hasRegistration() => _registration != null;

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  set interests(List<Interests>? val) => _interests = val;

  void updateInterests(Function(List<Interests>) updateFn) {
    updateFn(_interests ??= []);
  }

  bool hasInterests() => _interests != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  set createdat(DateTime? val) => _createdat = val;

  bool hasCreatedat() => _createdat != null;

  // "events" field.
  List<DocumentReference>? _events;
  List<DocumentReference> get events => _events ?? const [];
  set events(List<DocumentReference>? val) => _events = val;

  void updateEvents(Function(List<DocumentReference>) updateFn) {
    updateFn(_events ??= []);
  }

  bool hasEvents() => _events != null;

  // "admin" field.
  List<DocumentReference>? _admin;
  List<DocumentReference> get admin => _admin ?? const [];
  set admin(List<DocumentReference>? val) => _admin = val;

  void updateAdmin(Function(List<DocumentReference>) updateFn) {
    updateFn(_admin ??= []);
  }

  bool hasAdmin() => _admin != null;

  // "grouprequests" field.
  List<DocumentReference>? _grouprequests;
  List<DocumentReference> get grouprequests => _grouprequests ?? const [];
  set grouprequests(List<DocumentReference>? val) => _grouprequests = val;

  void updateGrouprequests(Function(List<DocumentReference>) updateFn) {
    updateFn(_grouprequests ??= []);
  }

  bool hasGrouprequests() => _grouprequests != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  set createdby(DocumentReference? val) => _createdby = val;

  bool hasCreatedby() => _createdby != null;

  // "post" field.
  List<DocumentReference>? _post;
  List<DocumentReference> get post => _post ?? const [];
  set post(List<DocumentReference>? val) => _post = val;

  void updatePost(Function(List<DocumentReference>) updateFn) {
    updateFn(_post ??= []);
  }

  bool hasPost() => _post != null;

  static GroupStruct fromMap(Map<String, dynamic> data) => GroupStruct(
        name: data['name'] as String?,
        city: data['city'] as String?,
        description: data['description'] as String?,
        members: getDataList(data['members']),
        banner: data['banner'] as String?,
        images: getDataList(data['images']),
        registration: data['registration'] is Registration
            ? data['registration']
            : deserializeEnum<Registration>(data['registration']),
        interests: getEnumList<Interests>(data['interests']),
        createdat: data['createdat'] as DateTime?,
        events: getDataList(data['events']),
        admin: getDataList(data['admin']),
        grouprequests: getDataList(data['grouprequests']),
        createdby: data['createdby'] as DocumentReference?,
        post: getDataList(data['post']),
      );

  static GroupStruct? maybeFromMap(dynamic data) =>
      data is Map ? GroupStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'city': _city,
        'description': _description,
        'members': _members,
        'banner': _banner,
        'images': _images,
        'registration': _registration?.serialize(),
        'interests': _interests?.map((e) => e.serialize()).toList(),
        'createdat': _createdat,
        'events': _events,
        'admin': _admin,
        'grouprequests': _grouprequests,
        'createdby': _createdby,
        'post': _post,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'city': serializeParam(
          _city,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'members': serializeParam(
          _members,
          ParamType.DocumentReference,
          isList: true,
        ),
        'banner': serializeParam(
          _banner,
          ParamType.String,
        ),
        'images': serializeParam(
          _images,
          ParamType.String,
          isList: true,
        ),
        'registration': serializeParam(
          _registration,
          ParamType.Enum,
        ),
        'interests': serializeParam(
          _interests,
          ParamType.Enum,
          isList: true,
        ),
        'createdat': serializeParam(
          _createdat,
          ParamType.DateTime,
        ),
        'events': serializeParam(
          _events,
          ParamType.DocumentReference,
          isList: true,
        ),
        'admin': serializeParam(
          _admin,
          ParamType.DocumentReference,
          isList: true,
        ),
        'grouprequests': serializeParam(
          _grouprequests,
          ParamType.DocumentReference,
          isList: true,
        ),
        'createdby': serializeParam(
          _createdby,
          ParamType.DocumentReference,
        ),
        'post': serializeParam(
          _post,
          ParamType.DocumentReference,
          isList: true,
        ),
      }.withoutNulls;

  static GroupStruct fromSerializableMap(Map<String, dynamic> data) =>
      GroupStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        city: deserializeParam(
          data['city'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        members: deserializeParam<DocumentReference>(
          data['members'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        banner: deserializeParam(
          data['banner'],
          ParamType.String,
          false,
        ),
        images: deserializeParam<String>(
          data['images'],
          ParamType.String,
          true,
        ),
        registration: deserializeParam<Registration>(
          data['registration'],
          ParamType.Enum,
          false,
        ),
        interests: deserializeParam<Interests>(
          data['interests'],
          ParamType.Enum,
          true,
        ),
        createdat: deserializeParam(
          data['createdat'],
          ParamType.DateTime,
          false,
        ),
        events: deserializeParam<DocumentReference>(
          data['events'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['events'],
        ),
        admin: deserializeParam<DocumentReference>(
          data['admin'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        grouprequests: deserializeParam<DocumentReference>(
          data['grouprequests'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['grouprequest'],
        ),
        createdby: deserializeParam(
          data['createdby'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        post: deserializeParam<DocumentReference>(
          data['post'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['posts'],
        ),
      );

  @override
  String toString() => 'GroupStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is GroupStruct &&
        name == other.name &&
        city == other.city &&
        description == other.description &&
        listEquality.equals(members, other.members) &&
        banner == other.banner &&
        listEquality.equals(images, other.images) &&
        registration == other.registration &&
        listEquality.equals(interests, other.interests) &&
        createdat == other.createdat &&
        listEquality.equals(events, other.events) &&
        listEquality.equals(admin, other.admin) &&
        listEquality.equals(grouprequests, other.grouprequests) &&
        createdby == other.createdby &&
        listEquality.equals(post, other.post);
  }

  @override
  int get hashCode => const ListEquality().hash([
        name,
        city,
        description,
        members,
        banner,
        images,
        registration,
        interests,
        createdat,
        events,
        admin,
        grouprequests,
        createdby,
        post
      ]);
}

GroupStruct createGroupStruct({
  String? name,
  String? city,
  String? description,
  String? banner,
  Registration? registration,
  DateTime? createdat,
  DocumentReference? createdby,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GroupStruct(
      name: name,
      city: city,
      description: description,
      banner: banner,
      registration: registration,
      createdat: createdat,
      createdby: createdby,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GroupStruct? updateGroupStruct(
  GroupStruct? group, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    group
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGroupStructData(
  Map<String, dynamic> firestoreData,
  GroupStruct? group,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (group == null) {
    return;
  }
  if (group.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && group.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final groupData = getGroupFirestoreData(group, forFieldValue);
  final nestedData = groupData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = group.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGroupFirestoreData(
  GroupStruct? group, [
  bool forFieldValue = false,
]) {
  if (group == null) {
    return {};
  }
  final firestoreData = mapToFirestore(group.toMap());

  // Add any Firestore field values
  mapToFirestore(group.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGroupListFirestoreData(
  List<GroupStruct>? groups,
) =>
    groups?.map((e) => getGroupFirestoreData(e, true)).toList() ?? [];
