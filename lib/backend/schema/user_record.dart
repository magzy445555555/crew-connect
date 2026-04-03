import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserRecord extends FirestoreRecord {
  UserRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "profession" field.
  String? _profession;
  String get profession => _profession ?? '';
  bool hasProfession() => _profession != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  // "funny" field.
  Funny? _funny;
  Funny? get funny => _funny;
  bool hasFunny() => _funny != null;

  // "schooling" field.
  Schooling? _schooling;
  Schooling? get schooling => _schooling;
  bool hasSchooling() => _schooling != null;

  // "religious" field.
  Religious? _religious;
  Religious? get religious => _religious;
  bool hasReligious() => _religious != null;

  // "politicalleanings" field.
  Political? _politicalleanings;
  Political? get politicalleanings => _politicalleanings;
  bool hasPoliticalleanings() => _politicalleanings != null;

  // "music" field.
  List<Music>? _music;
  List<Music> get music => _music ?? const [];
  bool hasMusic() => _music != null;

  // "partylevel" field.
  PartyLevel? _partylevel;
  PartyLevel? get partylevel => _partylevel;
  bool hasPartylevel() => _partylevel != null;

  // "friend" field.
  List<DocumentReference>? _friend;
  List<DocumentReference> get friend => _friend ?? const [];
  bool hasFriend() => _friend != null;

  // "calleddick" field.
  List<DocumentReference>? _calleddick;
  List<DocumentReference> get calleddick => _calleddick ?? const [];
  bool hasCalleddick() => _calleddick != null;

  // "callingdick" field.
  List<DocumentReference>? _callingdick;
  List<DocumentReference> get callingdick => _callingdick ?? const [];
  bool hasCallingdick() => _callingdick != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "friendrequests" field.
  List<DocumentReference>? _friendrequests;
  List<DocumentReference> get friendrequests => _friendrequests ?? const [];
  bool hasFriendrequests() => _friendrequests != null;

  // "photos" field.
  List<String>? _photos;
  List<String> get photos => _photos ?? const [];
  bool hasPhotos() => _photos != null;

  // "banner" field.
  String? _banner;
  String get banner => _banner ?? '';
  bool hasBanner() => _banner != null;

  // "groups" field.
  List<DocumentReference>? _groups;
  List<DocumentReference> get groups => _groups ?? const [];
  bool hasGroups() => _groups != null;

  // "events" field.
  List<DocumentReference>? _events;
  List<DocumentReference> get events => _events ?? const [];
  bool hasEvents() => _events != null;

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  bool hasInterests() => _interests != null;

  // "grouprequests" field.
  List<DocumentReference>? _grouprequests;
  List<DocumentReference> get grouprequests => _grouprequests ?? const [];
  bool hasGrouprequests() => _grouprequests != null;

  // "skills" field.
  List<String>? _skills;
  List<String> get skills => _skills ?? const [];
  bool hasSkills() => _skills != null;

  // "personreview" field.
  List<DocumentReference>? _personreview;
  List<DocumentReference> get personreview => _personreview ?? const [];
  bool hasPersonreview() => _personreview != null;

  // "interestskilllevel" field.
  List<DocumentReference>? _interestskilllevel;
  List<DocumentReference> get interestskilllevel =>
      _interestskilllevel ?? const [];
  bool hasInterestskilllevel() => _interestskilllevel != null;

  // "bday" field.
  DateTime? _bday;
  DateTime? get bday => _bday;
  bool hasBday() => _bday != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  bool hasUsername() => _username != null;

  // "posts" field.
  List<DocumentReference>? _posts;
  List<DocumentReference> get posts => _posts ?? const [];
  bool hasPosts() => _posts != null;

  // "blocked" field.
  List<DocumentReference>? _blocked;
  List<DocumentReference> get blocked => _blocked ?? const [];
  bool hasBlocked() => _blocked != null;

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  bool hasAge() => _age != null;

  // "datinggoals" field.
  List<Datingoals>? _datinggoals;
  List<Datingoals> get datinggoals => _datinggoals ?? const [];
  bool hasDatinggoals() => _datinggoals != null;

  // "bodytype" field.
  Body? _bodytype;
  Body? get bodytype => _bodytype;
  bool hasBodytype() => _bodytype != null;

  // "agerange" field.
  double? _agerange;
  double get agerange => _agerange ?? 0.0;
  bool hasAgerange() => _agerange != null;

  // "distance" field.
  int? _distance;
  int get distance => _distance ?? 0;
  bool hasDistance() => _distance != null;

  // "matches" field.
  List<String>? _matches;
  List<String> get matches => _matches ?? const [];
  bool hasMatches() => _matches != null;

  // "reject" field.
  List<String>? _reject;
  List<String> get reject => _reject ?? const [];
  bool hasReject() => _reject != null;

  // "desiredgender" field.
  Gender? _desiredgender;
  Gender? get desiredgender => _desiredgender;
  bool hasDesiredgender() => _desiredgender != null;

  // "isdate" field.
  bool? _isdate;
  bool get isdate => _isdate ?? false;
  bool hasIsdate() => _isdate != null;

  // "gender" field.
  Gender? _gender;
  Gender? get gender => _gender;
  bool hasGender() => _gender != null;

  // "yourbody" field.
  Body? _yourbody;
  Body? get yourbody => _yourbody;
  bool hasYourbody() => _yourbody != null;

  // "invite" field.
  List<DocumentReference>? _invite;
  List<DocumentReference> get invite => _invite ?? const [];
  bool hasInvite() => _invite != null;

  // "linkedup" field.
  List<DocumentReference>? _linkedup;
  List<DocumentReference> get linkedup => _linkedup ?? const [];
  bool hasLinkedup() => _linkedup != null;

  // "notification" field.
  List<DocumentReference>? _notification;
  List<DocumentReference> get notification => _notification ?? const [];
  bool hasNotification() => _notification != null;

  // "agerangemax" field.
  double? _agerangemax;
  double get agerangemax => _agerangemax ?? 0.0;
  bool hasAgerangemax() => _agerangemax != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _profession = snapshotData['profession'] as String?;
    _city = snapshotData['city'] as String?;
    _funny = snapshotData['funny'] is Funny
        ? snapshotData['funny']
        : deserializeEnum<Funny>(snapshotData['funny']);
    _schooling = snapshotData['schooling'] is Schooling
        ? snapshotData['schooling']
        : deserializeEnum<Schooling>(snapshotData['schooling']);
    _religious = snapshotData['religious'] is Religious
        ? snapshotData['religious']
        : deserializeEnum<Religious>(snapshotData['religious']);
    _politicalleanings = snapshotData['politicalleanings'] is Political
        ? snapshotData['politicalleanings']
        : deserializeEnum<Political>(snapshotData['politicalleanings']);
    _music = getEnumList<Music>(snapshotData['music']);
    _partylevel = snapshotData['partylevel'] is PartyLevel
        ? snapshotData['partylevel']
        : deserializeEnum<PartyLevel>(snapshotData['partylevel']);
    _friend = getDataList(snapshotData['friend']);
    _calleddick = getDataList(snapshotData['calleddick']);
    _callingdick = getDataList(snapshotData['callingdick']);
    _bio = snapshotData['bio'] as String?;
    _friendrequests = getDataList(snapshotData['friendrequests']);
    _photos = getDataList(snapshotData['photos']);
    _banner = snapshotData['banner'] as String?;
    _groups = getDataList(snapshotData['groups']);
    _events = getDataList(snapshotData['events']);
    _interests = getEnumList<Interests>(snapshotData['interests']);
    _grouprequests = getDataList(snapshotData['grouprequests']);
    _skills = getDataList(snapshotData['skills']);
    _personreview = getDataList(snapshotData['personreview']);
    _interestskilllevel = getDataList(snapshotData['interestskilllevel']);
    _bday = snapshotData['bday'] as DateTime?;
    _username = snapshotData['username'] as String?;
    _posts = getDataList(snapshotData['posts']);
    _blocked = getDataList(snapshotData['blocked']);
    _age = castToType<int>(snapshotData['age']);
    _datinggoals = getEnumList<Datingoals>(snapshotData['datinggoals']);
    _bodytype = snapshotData['bodytype'] is Body
        ? snapshotData['bodytype']
        : deserializeEnum<Body>(snapshotData['bodytype']);
    _agerange = castToType<double>(snapshotData['agerange']);
    _distance = castToType<int>(snapshotData['distance']);
    _matches = getDataList(snapshotData['matches']);
    _reject = getDataList(snapshotData['reject']);
    _desiredgender = snapshotData['desiredgender'] is Gender
        ? snapshotData['desiredgender']
        : deserializeEnum<Gender>(snapshotData['desiredgender']);
    _isdate = snapshotData['isdate'] as bool?;
    _gender = snapshotData['gender'] is Gender
        ? snapshotData['gender']
        : deserializeEnum<Gender>(snapshotData['gender']);
    _yourbody = snapshotData['yourbody'] is Body
        ? snapshotData['yourbody']
        : deserializeEnum<Body>(snapshotData['yourbody']);
    _invite = getDataList(snapshotData['invite']);
    _linkedup = getDataList(snapshotData['linkedup']);
    _notification = getDataList(snapshotData['notification']);
    _agerangemax = castToType<double>(snapshotData['agerangemax']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user');

  static Stream<UserRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserRecord.fromSnapshot(s));

  static Future<UserRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserRecord.fromSnapshot(s));

  static UserRecord fromSnapshot(DocumentSnapshot snapshot) => UserRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? profession,
  String? city,
  Funny? funny,
  Schooling? schooling,
  Religious? religious,
  Political? politicalleanings,
  PartyLevel? partylevel,
  String? bio,
  String? banner,
  DateTime? bday,
  String? username,
  int? age,
  Body? bodytype,
  double? agerange,
  int? distance,
  Gender? desiredgender,
  bool? isdate,
  Gender? gender,
  Body? yourbody,
  double? agerangemax,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'profession': profession,
      'city': city,
      'funny': funny,
      'schooling': schooling,
      'religious': religious,
      'politicalleanings': politicalleanings,
      'partylevel': partylevel,
      'bio': bio,
      'banner': banner,
      'bday': bday,
      'username': username,
      'age': age,
      'bodytype': bodytype,
      'agerange': agerange,
      'distance': distance,
      'desiredgender': desiredgender,
      'isdate': isdate,
      'gender': gender,
      'yourbody': yourbody,
      'agerangemax': agerangemax,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserRecordDocumentEquality implements Equality<UserRecord> {
  const UserRecordDocumentEquality();

  @override
  bool equals(UserRecord? e1, UserRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.profession == e2?.profession &&
        e1?.city == e2?.city &&
        e1?.funny == e2?.funny &&
        e1?.schooling == e2?.schooling &&
        e1?.religious == e2?.religious &&
        e1?.politicalleanings == e2?.politicalleanings &&
        listEquality.equals(e1?.music, e2?.music) &&
        e1?.partylevel == e2?.partylevel &&
        listEquality.equals(e1?.friend, e2?.friend) &&
        listEquality.equals(e1?.calleddick, e2?.calleddick) &&
        listEquality.equals(e1?.callingdick, e2?.callingdick) &&
        e1?.bio == e2?.bio &&
        listEquality.equals(e1?.friendrequests, e2?.friendrequests) &&
        listEquality.equals(e1?.photos, e2?.photos) &&
        e1?.banner == e2?.banner &&
        listEquality.equals(e1?.groups, e2?.groups) &&
        listEquality.equals(e1?.events, e2?.events) &&
        listEquality.equals(e1?.interests, e2?.interests) &&
        listEquality.equals(e1?.grouprequests, e2?.grouprequests) &&
        listEquality.equals(e1?.skills, e2?.skills) &&
        listEquality.equals(e1?.personreview, e2?.personreview) &&
        listEquality.equals(e1?.interestskilllevel, e2?.interestskilllevel) &&
        e1?.bday == e2?.bday &&
        e1?.username == e2?.username &&
        listEquality.equals(e1?.posts, e2?.posts) &&
        listEquality.equals(e1?.blocked, e2?.blocked) &&
        e1?.age == e2?.age &&
        listEquality.equals(e1?.datinggoals, e2?.datinggoals) &&
        e1?.bodytype == e2?.bodytype &&
        e1?.agerange == e2?.agerange &&
        e1?.distance == e2?.distance &&
        listEquality.equals(e1?.matches, e2?.matches) &&
        listEquality.equals(e1?.reject, e2?.reject) &&
        e1?.desiredgender == e2?.desiredgender &&
        e1?.isdate == e2?.isdate &&
        e1?.gender == e2?.gender &&
        e1?.yourbody == e2?.yourbody &&
        listEquality.equals(e1?.invite, e2?.invite) &&
        listEquality.equals(e1?.linkedup, e2?.linkedup) &&
        listEquality.equals(e1?.notification, e2?.notification) &&
        e1?.agerangemax == e2?.agerangemax;
  }

  @override
  int hash(UserRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.profession,
        e?.city,
        e?.funny,
        e?.schooling,
        e?.religious,
        e?.politicalleanings,
        e?.music,
        e?.partylevel,
        e?.friend,
        e?.calleddick,
        e?.callingdick,
        e?.bio,
        e?.friendrequests,
        e?.photos,
        e?.banner,
        e?.groups,
        e?.events,
        e?.interests,
        e?.grouprequests,
        e?.skills,
        e?.personreview,
        e?.interestskilllevel,
        e?.bday,
        e?.username,
        e?.posts,
        e?.blocked,
        e?.age,
        e?.datinggoals,
        e?.bodytype,
        e?.agerange,
        e?.distance,
        e?.matches,
        e?.reject,
        e?.desiredgender,
        e?.isdate,
        e?.gender,
        e?.yourbody,
        e?.invite,
        e?.linkedup,
        e?.notification,
        e?.agerangemax
      ]);

  @override
  bool isValidKey(Object? o) => o is UserRecord;
}
