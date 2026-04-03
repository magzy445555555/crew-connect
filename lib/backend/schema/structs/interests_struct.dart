// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InterestsStruct extends FFFirebaseStruct {
  InterestsStruct({
    Interests? name,
    String? banner,
    List<String>? images,
    List<DocumentReference>? groups,
    List<DocumentReference>? events,
    List<DocumentReference>? usersinto,
    List<DocumentReference>? masters,
    Skill? skill,
    DocumentReference? user,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _banner = banner,
        _images = images,
        _groups = groups,
        _events = events,
        _usersinto = usersinto,
        _masters = masters,
        _skill = skill,
        _user = user,
        super(firestoreUtilData);

  // "name" field.
  Interests? _name;
  Interests? get name => _name;
  set name(Interests? val) => _name = val;

  bool hasName() => _name != null;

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

  // "groups" field.
  List<DocumentReference>? _groups;
  List<DocumentReference> get groups => _groups ?? const [];
  set groups(List<DocumentReference>? val) => _groups = val;

  void updateGroups(Function(List<DocumentReference>) updateFn) {
    updateFn(_groups ??= []);
  }

  bool hasGroups() => _groups != null;

  // "events" field.
  List<DocumentReference>? _events;
  List<DocumentReference> get events => _events ?? const [];
  set events(List<DocumentReference>? val) => _events = val;

  void updateEvents(Function(List<DocumentReference>) updateFn) {
    updateFn(_events ??= []);
  }

  bool hasEvents() => _events != null;

  // "usersinto" field.
  List<DocumentReference>? _usersinto;
  List<DocumentReference> get usersinto => _usersinto ?? const [];
  set usersinto(List<DocumentReference>? val) => _usersinto = val;

  void updateUsersinto(Function(List<DocumentReference>) updateFn) {
    updateFn(_usersinto ??= []);
  }

  bool hasUsersinto() => _usersinto != null;

  // "masters" field.
  List<DocumentReference>? _masters;
  List<DocumentReference> get masters => _masters ?? const [];
  set masters(List<DocumentReference>? val) => _masters = val;

  void updateMasters(Function(List<DocumentReference>) updateFn) {
    updateFn(_masters ??= []);
  }

  bool hasMasters() => _masters != null;

  // "skill" field.
  Skill? _skill;
  Skill? get skill => _skill;
  set skill(Skill? val) => _skill = val;

  bool hasSkill() => _skill != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  set user(DocumentReference? val) => _user = val;

  bool hasUser() => _user != null;

  static InterestsStruct fromMap(Map<String, dynamic> data) => InterestsStruct(
        name: data['name'] is Interests
            ? data['name']
            : deserializeEnum<Interests>(data['name']),
        banner: data['banner'] as String?,
        images: getDataList(data['images']),
        groups: getDataList(data['groups']),
        events: getDataList(data['events']),
        usersinto: getDataList(data['usersinto']),
        masters: getDataList(data['masters']),
        skill: data['skill'] is Skill
            ? data['skill']
            : deserializeEnum<Skill>(data['skill']),
        user: data['user'] as DocumentReference?,
      );

  static InterestsStruct? maybeFromMap(dynamic data) => data is Map
      ? InterestsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name?.serialize(),
        'banner': _banner,
        'images': _images,
        'groups': _groups,
        'events': _events,
        'usersinto': _usersinto,
        'masters': _masters,
        'skill': _skill?.serialize(),
        'user': _user,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.Enum,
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
        'groups': serializeParam(
          _groups,
          ParamType.DocumentReference,
          isList: true,
        ),
        'events': serializeParam(
          _events,
          ParamType.DocumentReference,
          isList: true,
        ),
        'usersinto': serializeParam(
          _usersinto,
          ParamType.DocumentReference,
          isList: true,
        ),
        'masters': serializeParam(
          _masters,
          ParamType.DocumentReference,
          isList: true,
        ),
        'skill': serializeParam(
          _skill,
          ParamType.Enum,
        ),
        'user': serializeParam(
          _user,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static InterestsStruct fromSerializableMap(Map<String, dynamic> data) =>
      InterestsStruct(
        name: deserializeParam<Interests>(
          data['name'],
          ParamType.Enum,
          false,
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
        groups: deserializeParam<DocumentReference>(
          data['groups'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['group'],
        ),
        events: deserializeParam<DocumentReference>(
          data['events'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['events'],
        ),
        usersinto: deserializeParam<DocumentReference>(
          data['usersinto'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        masters: deserializeParam<DocumentReference>(
          data['masters'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        skill: deserializeParam<Skill>(
          data['skill'],
          ParamType.Enum,
          false,
        ),
        user: deserializeParam(
          data['user'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
      );

  @override
  String toString() => 'InterestsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is InterestsStruct &&
        name == other.name &&
        banner == other.banner &&
        listEquality.equals(images, other.images) &&
        listEquality.equals(groups, other.groups) &&
        listEquality.equals(events, other.events) &&
        listEquality.equals(usersinto, other.usersinto) &&
        listEquality.equals(masters, other.masters) &&
        skill == other.skill &&
        user == other.user;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [name, banner, images, groups, events, usersinto, masters, skill, user]);
}

InterestsStruct createInterestsStruct({
  Interests? name,
  String? banner,
  Skill? skill,
  DocumentReference? user,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    InterestsStruct(
      name: name,
      banner: banner,
      skill: skill,
      user: user,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

InterestsStruct? updateInterestsStruct(
  InterestsStruct? interests, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    interests
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addInterestsStructData(
  Map<String, dynamic> firestoreData,
  InterestsStruct? interests,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (interests == null) {
    return;
  }
  if (interests.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && interests.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final interestsData = getInterestsFirestoreData(interests, forFieldValue);
  final nestedData = interestsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = interests.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getInterestsFirestoreData(
  InterestsStruct? interests, [
  bool forFieldValue = false,
]) {
  if (interests == null) {
    return {};
  }
  final firestoreData = mapToFirestore(interests.toMap());

  // Add any Firestore field values
  mapToFirestore(interests.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getInterestsListFirestoreData(
  List<InterestsStruct>? interestss,
) =>
    interestss?.map((e) => getInterestsFirestoreData(e, true)).toList() ?? [];
