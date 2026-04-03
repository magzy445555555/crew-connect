// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventsStruct extends FFFirebaseStruct {
  EventsStruct({
    String? name,
    String? city,
    DateTime? date,
    int? admission,
    String? description,
    String? address,
    List<DocumentReference>? attendees,
    List<Interests>? interests,
    List<DocumentReference>? groups,
    DocumentReference? createdby,
    String? banner,
    List<String>? images,
    bool? isfree,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _city = city,
        _date = date,
        _admission = admission,
        _description = description,
        _address = address,
        _attendees = attendees,
        _interests = interests,
        _groups = groups,
        _createdby = createdby,
        _banner = banner,
        _images = images,
        _isfree = isfree,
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

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  // "admission" field.
  int? _admission;
  int get admission => _admission ?? 0;
  set admission(int? val) => _admission = val;

  void incrementAdmission(int amount) => admission = admission + amount;

  bool hasAdmission() => _admission != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  set address(String? val) => _address = val;

  bool hasAddress() => _address != null;

  // "attendees" field.
  List<DocumentReference>? _attendees;
  List<DocumentReference> get attendees => _attendees ?? const [];
  set attendees(List<DocumentReference>? val) => _attendees = val;

  void updateAttendees(Function(List<DocumentReference>) updateFn) {
    updateFn(_attendees ??= []);
  }

  bool hasAttendees() => _attendees != null;

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  set interests(List<Interests>? val) => _interests = val;

  void updateInterests(Function(List<Interests>) updateFn) {
    updateFn(_interests ??= []);
  }

  bool hasInterests() => _interests != null;

  // "groups" field.
  List<DocumentReference>? _groups;
  List<DocumentReference> get groups => _groups ?? const [];
  set groups(List<DocumentReference>? val) => _groups = val;

  void updateGroups(Function(List<DocumentReference>) updateFn) {
    updateFn(_groups ??= []);
  }

  bool hasGroups() => _groups != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  set createdby(DocumentReference? val) => _createdby = val;

  bool hasCreatedby() => _createdby != null;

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

  // "isfree" field.
  bool? _isfree;
  bool get isfree => _isfree ?? false;
  set isfree(bool? val) => _isfree = val;

  bool hasIsfree() => _isfree != null;

  static EventsStruct fromMap(Map<String, dynamic> data) => EventsStruct(
        name: data['name'] as String?,
        city: data['city'] as String?,
        date: data['date'] as DateTime?,
        admission: castToType<int>(data['admission']),
        description: data['description'] as String?,
        address: data['address'] as String?,
        attendees: getDataList(data['attendees']),
        interests: getEnumList<Interests>(data['interests']),
        groups: getDataList(data['groups']),
        createdby: data['createdby'] as DocumentReference?,
        banner: data['banner'] as String?,
        images: getDataList(data['images']),
        isfree: data['isfree'] as bool?,
      );

  static EventsStruct? maybeFromMap(dynamic data) =>
      data is Map ? EventsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'city': _city,
        'date': _date,
        'admission': _admission,
        'description': _description,
        'address': _address,
        'attendees': _attendees,
        'interests': _interests?.map((e) => e.serialize()).toList(),
        'groups': _groups,
        'createdby': _createdby,
        'banner': _banner,
        'images': _images,
        'isfree': _isfree,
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
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
        'admission': serializeParam(
          _admission,
          ParamType.int,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'address': serializeParam(
          _address,
          ParamType.String,
        ),
        'attendees': serializeParam(
          _attendees,
          ParamType.DocumentReference,
          isList: true,
        ),
        'interests': serializeParam(
          _interests,
          ParamType.Enum,
          isList: true,
        ),
        'groups': serializeParam(
          _groups,
          ParamType.DocumentReference,
          isList: true,
        ),
        'createdby': serializeParam(
          _createdby,
          ParamType.DocumentReference,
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
        'isfree': serializeParam(
          _isfree,
          ParamType.bool,
        ),
      }.withoutNulls;

  static EventsStruct fromSerializableMap(Map<String, dynamic> data) =>
      EventsStruct(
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
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
        admission: deserializeParam(
          data['admission'],
          ParamType.int,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        address: deserializeParam(
          data['address'],
          ParamType.String,
          false,
        ),
        attendees: deserializeParam<DocumentReference>(
          data['attendees'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        interests: deserializeParam<Interests>(
          data['interests'],
          ParamType.Enum,
          true,
        ),
        groups: deserializeParam<DocumentReference>(
          data['groups'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['group'],
        ),
        createdby: deserializeParam(
          data['createdby'],
          ParamType.DocumentReference,
          false,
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
        isfree: deserializeParam(
          data['isfree'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'EventsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is EventsStruct &&
        name == other.name &&
        city == other.city &&
        date == other.date &&
        admission == other.admission &&
        description == other.description &&
        address == other.address &&
        listEquality.equals(attendees, other.attendees) &&
        listEquality.equals(interests, other.interests) &&
        listEquality.equals(groups, other.groups) &&
        createdby == other.createdby &&
        banner == other.banner &&
        listEquality.equals(images, other.images) &&
        isfree == other.isfree;
  }

  @override
  int get hashCode => const ListEquality().hash([
        name,
        city,
        date,
        admission,
        description,
        address,
        attendees,
        interests,
        groups,
        createdby,
        banner,
        images,
        isfree
      ]);
}

EventsStruct createEventsStruct({
  String? name,
  String? city,
  DateTime? date,
  int? admission,
  String? description,
  String? address,
  DocumentReference? createdby,
  String? banner,
  bool? isfree,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    EventsStruct(
      name: name,
      city: city,
      date: date,
      admission: admission,
      description: description,
      address: address,
      createdby: createdby,
      banner: banner,
      isfree: isfree,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

EventsStruct? updateEventsStruct(
  EventsStruct? events, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    events
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addEventsStructData(
  Map<String, dynamic> firestoreData,
  EventsStruct? events,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (events == null) {
    return;
  }
  if (events.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && events.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final eventsData = getEventsFirestoreData(events, forFieldValue);
  final nestedData = eventsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = events.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getEventsFirestoreData(
  EventsStruct? events, [
  bool forFieldValue = false,
]) {
  if (events == null) {
    return {};
  }
  final firestoreData = mapToFirestore(events.toMap());

  // Add any Firestore field values
  mapToFirestore(events.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getEventsListFirestoreData(
  List<EventsStruct>? eventss,
) =>
    eventss?.map((e) => getEventsFirestoreData(e, true)).toList() ?? [];
