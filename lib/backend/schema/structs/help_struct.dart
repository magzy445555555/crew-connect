// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HelpStruct extends FFFirebaseStruct {
  HelpStruct({
    List<Interests>? interests,
    String? helpwanted,
    List<String>? skillsoffered,
    String? city,
    DocumentReference? createdby,
    DateTime? createdat,
    List<String>? images,
    String? description,
    List<Swaps>? swaps,
    String? timeframe,
    bool? topad,
    bool? maxvis,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _interests = interests,
        _helpwanted = helpwanted,
        _skillsoffered = skillsoffered,
        _city = city,
        _createdby = createdby,
        _createdat = createdat,
        _images = images,
        _description = description,
        _swaps = swaps,
        _timeframe = timeframe,
        _topad = topad,
        _maxvis = maxvis,
        super(firestoreUtilData);

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  set interests(List<Interests>? val) => _interests = val;

  void updateInterests(Function(List<Interests>) updateFn) {
    updateFn(_interests ??= []);
  }

  bool hasInterests() => _interests != null;

  // "helpwanted" field.
  String? _helpwanted;
  String get helpwanted => _helpwanted ?? '';
  set helpwanted(String? val) => _helpwanted = val;

  bool hasHelpwanted() => _helpwanted != null;

  // "skillsoffered" field.
  List<String>? _skillsoffered;
  List<String> get skillsoffered => _skillsoffered ?? const [];
  set skillsoffered(List<String>? val) => _skillsoffered = val;

  void updateSkillsoffered(Function(List<String>) updateFn) {
    updateFn(_skillsoffered ??= []);
  }

  bool hasSkillsoffered() => _skillsoffered != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "createdby" field.
  DocumentReference? _createdby;
  DocumentReference? get createdby => _createdby;
  set createdby(DocumentReference? val) => _createdby = val;

  bool hasCreatedby() => _createdby != null;

  // "createdat" field.
  DateTime? _createdat;
  DateTime? get createdat => _createdat;
  set createdat(DateTime? val) => _createdat = val;

  bool hasCreatedat() => _createdat != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  set images(List<String>? val) => _images = val;

  void updateImages(Function(List<String>) updateFn) {
    updateFn(_images ??= []);
  }

  bool hasImages() => _images != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "swaps" field.
  List<Swaps>? _swaps;
  List<Swaps> get swaps => _swaps ?? const [];
  set swaps(List<Swaps>? val) => _swaps = val;

  void updateSwaps(Function(List<Swaps>) updateFn) {
    updateFn(_swaps ??= []);
  }

  bool hasSwaps() => _swaps != null;

  // "timeframe" field.
  String? _timeframe;
  String get timeframe => _timeframe ?? '';
  set timeframe(String? val) => _timeframe = val;

  bool hasTimeframe() => _timeframe != null;

  // "topad" field.
  bool? _topad;
  bool get topad => _topad ?? false;
  set topad(bool? val) => _topad = val;

  bool hasTopad() => _topad != null;

  // "maxvis" field.
  bool? _maxvis;
  bool get maxvis => _maxvis ?? false;
  set maxvis(bool? val) => _maxvis = val;

  bool hasMaxvis() => _maxvis != null;

  static HelpStruct fromMap(Map<String, dynamic> data) => HelpStruct(
        interests: getEnumList<Interests>(data['interests']),
        helpwanted: data['helpwanted'] as String?,
        skillsoffered: getDataList(data['skillsoffered']),
        city: data['city'] as String?,
        createdby: data['createdby'] as DocumentReference?,
        createdat: data['createdat'] as DateTime?,
        images: getDataList(data['images']),
        description: data['description'] as String?,
        swaps: getEnumList<Swaps>(data['swaps']),
        timeframe: data['timeframe'] as String?,
        topad: data['topad'] as bool?,
        maxvis: data['maxvis'] as bool?,
      );

  static HelpStruct? maybeFromMap(dynamic data) =>
      data is Map ? HelpStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'interests': _interests?.map((e) => e.serialize()).toList(),
        'helpwanted': _helpwanted,
        'skillsoffered': _skillsoffered,
        'city': _city,
        'createdby': _createdby,
        'createdat': _createdat,
        'images': _images,
        'description': _description,
        'swaps': _swaps?.map((e) => e.serialize()).toList(),
        'timeframe': _timeframe,
        'topad': _topad,
        'maxvis': _maxvis,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'interests': serializeParam(
          _interests,
          ParamType.Enum,
          isList: true,
        ),
        'helpwanted': serializeParam(
          _helpwanted,
          ParamType.String,
        ),
        'skillsoffered': serializeParam(
          _skillsoffered,
          ParamType.String,
          isList: true,
        ),
        'city': serializeParam(
          _city,
          ParamType.String,
        ),
        'createdby': serializeParam(
          _createdby,
          ParamType.DocumentReference,
        ),
        'createdat': serializeParam(
          _createdat,
          ParamType.DateTime,
        ),
        'images': serializeParam(
          _images,
          ParamType.String,
          isList: true,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'swaps': serializeParam(
          _swaps,
          ParamType.Enum,
          isList: true,
        ),
        'timeframe': serializeParam(
          _timeframe,
          ParamType.String,
        ),
        'topad': serializeParam(
          _topad,
          ParamType.bool,
        ),
        'maxvis': serializeParam(
          _maxvis,
          ParamType.bool,
        ),
      }.withoutNulls;

  static HelpStruct fromSerializableMap(Map<String, dynamic> data) =>
      HelpStruct(
        interests: deserializeParam<Interests>(
          data['interests'],
          ParamType.Enum,
          true,
        ),
        helpwanted: deserializeParam(
          data['helpwanted'],
          ParamType.String,
          false,
        ),
        skillsoffered: deserializeParam<String>(
          data['skillsoffered'],
          ParamType.String,
          true,
        ),
        city: deserializeParam(
          data['city'],
          ParamType.String,
          false,
        ),
        createdby: deserializeParam(
          data['createdby'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        createdat: deserializeParam(
          data['createdat'],
          ParamType.DateTime,
          false,
        ),
        images: deserializeParam<String>(
          data['images'],
          ParamType.String,
          true,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        swaps: deserializeParam<Swaps>(
          data['swaps'],
          ParamType.Enum,
          true,
        ),
        timeframe: deserializeParam(
          data['timeframe'],
          ParamType.String,
          false,
        ),
        topad: deserializeParam(
          data['topad'],
          ParamType.bool,
          false,
        ),
        maxvis: deserializeParam(
          data['maxvis'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'HelpStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is HelpStruct &&
        listEquality.equals(interests, other.interests) &&
        helpwanted == other.helpwanted &&
        listEquality.equals(skillsoffered, other.skillsoffered) &&
        city == other.city &&
        createdby == other.createdby &&
        createdat == other.createdat &&
        listEquality.equals(images, other.images) &&
        description == other.description &&
        listEquality.equals(swaps, other.swaps) &&
        timeframe == other.timeframe &&
        topad == other.topad &&
        maxvis == other.maxvis;
  }

  @override
  int get hashCode => const ListEquality().hash([
        interests,
        helpwanted,
        skillsoffered,
        city,
        createdby,
        createdat,
        images,
        description,
        swaps,
        timeframe,
        topad,
        maxvis
      ]);
}

HelpStruct createHelpStruct({
  String? helpwanted,
  String? city,
  DocumentReference? createdby,
  DateTime? createdat,
  String? description,
  String? timeframe,
  bool? topad,
  bool? maxvis,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    HelpStruct(
      helpwanted: helpwanted,
      city: city,
      createdby: createdby,
      createdat: createdat,
      description: description,
      timeframe: timeframe,
      topad: topad,
      maxvis: maxvis,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

HelpStruct? updateHelpStruct(
  HelpStruct? help, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    help
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addHelpStructData(
  Map<String, dynamic> firestoreData,
  HelpStruct? help,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (help == null) {
    return;
  }
  if (help.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && help.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final helpData = getHelpFirestoreData(help, forFieldValue);
  final nestedData = helpData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = help.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getHelpFirestoreData(
  HelpStruct? help, [
  bool forFieldValue = false,
]) {
  if (help == null) {
    return {};
  }
  final firestoreData = mapToFirestore(help.toMap());

  // Add any Firestore field values
  mapToFirestore(help.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getHelpListFirestoreData(
  List<HelpStruct>? helps,
) =>
    helps?.map((e) => getHelpFirestoreData(e, true)).toList() ?? [];
