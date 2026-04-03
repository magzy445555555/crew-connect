// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserStruct extends FFFirebaseStruct {
  UserStruct({
    String? email,
    String? displayName,
    Religious? religious,
    String? city,
    String? bio,
    Schooling? schooling,
    Funny? funny,
    List<Interests>? interests,
    String? photoUrl,
    DateTime? createdTime,
    String? phoneNumber,
    String? profession,
    Political? politicalleanings,
    PartyLevel? partylevel,
    List<Music>? music,
    String? uid,
    List<DocumentReference>? friend,
    List<DocumentReference>? friendrequests,
    List<DocumentReference>? calleddick,
    List<DocumentReference>? callingdick,
    List<String>? photos,
    String? banner,
    List<DocumentReference>? groups,
    List<DocumentReference>? events,
    List<DocumentReference>? grouprequests,
    List<String>? skills,
    List<DocumentReference>? personreview,
    List<DocumentReference>? interestskilllevel,
    DateTime? bday,
    String? username,
    List<DocumentReference>? posts,
    List<DocumentReference>? blocked,
    int? age,
    List<Datingoals>? datinggoals,
    Body? bodytype,
    double? agerange,
    int? distance,
    List<String>? matches,
    List<String>? rejects,
    Gender? desiredgender,
    bool? isdate,
    Gender? gender,
    Body? yourbody,
    List<DocumentReference>? invite,
    List<DocumentReference>? linkedup,
    List<DocumentReference>? notification,
    double? agerangemax,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _email = email,
        _displayName = displayName,
        _religious = religious,
        _city = city,
        _bio = bio,
        _schooling = schooling,
        _funny = funny,
        _interests = interests,
        _photoUrl = photoUrl,
        _createdTime = createdTime,
        _phoneNumber = phoneNumber,
        _profession = profession,
        _politicalleanings = politicalleanings,
        _partylevel = partylevel,
        _music = music,
        _uid = uid,
        _friend = friend,
        _friendrequests = friendrequests,
        _calleddick = calleddick,
        _callingdick = callingdick,
        _photos = photos,
        _banner = banner,
        _groups = groups,
        _events = events,
        _grouprequests = grouprequests,
        _skills = skills,
        _personreview = personreview,
        _interestskilllevel = interestskilllevel,
        _bday = bday,
        _username = username,
        _posts = posts,
        _blocked = blocked,
        _age = age,
        _datinggoals = datinggoals,
        _bodytype = bodytype,
        _agerange = agerange,
        _distance = distance,
        _matches = matches,
        _rejects = rejects,
        _desiredgender = desiredgender,
        _isdate = isdate,
        _gender = gender,
        _yourbody = yourbody,
        _invite = invite,
        _linkedup = linkedup,
        _notification = notification,
        _agerangemax = agerangemax,
        super(firestoreUtilData);

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  set displayName(String? val) => _displayName = val;

  bool hasDisplayName() => _displayName != null;

  // "religious" field.
  Religious? _religious;
  Religious? get religious => _religious;
  set religious(Religious? val) => _religious = val;

  bool hasReligious() => _religious != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  set bio(String? val) => _bio = val;

  bool hasBio() => _bio != null;

  // "schooling" field.
  Schooling? _schooling;
  Schooling? get schooling => _schooling;
  set schooling(Schooling? val) => _schooling = val;

  bool hasSchooling() => _schooling != null;

  // "funny" field.
  Funny? _funny;
  Funny? get funny => _funny;
  set funny(Funny? val) => _funny = val;

  bool hasFunny() => _funny != null;

  // "interests" field.
  List<Interests>? _interests;
  List<Interests> get interests => _interests ?? const [];
  set interests(List<Interests>? val) => _interests = val;

  void updateInterests(Function(List<Interests>) updateFn) {
    updateFn(_interests ??= []);
  }

  bool hasInterests() => _interests != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  set photoUrl(String? val) => _photoUrl = val;

  bool hasPhotoUrl() => _photoUrl != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  set createdTime(DateTime? val) => _createdTime = val;

  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  set phoneNumber(String? val) => _phoneNumber = val;

  bool hasPhoneNumber() => _phoneNumber != null;

  // "profession" field.
  String? _profession;
  String get profession => _profession ?? '';
  set profession(String? val) => _profession = val;

  bool hasProfession() => _profession != null;

  // "politicalleanings" field.
  Political? _politicalleanings;
  Political? get politicalleanings => _politicalleanings;
  set politicalleanings(Political? val) => _politicalleanings = val;

  bool hasPoliticalleanings() => _politicalleanings != null;

  // "partylevel" field.
  PartyLevel? _partylevel;
  PartyLevel? get partylevel => _partylevel;
  set partylevel(PartyLevel? val) => _partylevel = val;

  bool hasPartylevel() => _partylevel != null;

  // "music" field.
  List<Music>? _music;
  List<Music> get music => _music ?? const [];
  set music(List<Music>? val) => _music = val;

  void updateMusic(Function(List<Music>) updateFn) {
    updateFn(_music ??= []);
  }

  bool hasMusic() => _music != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  set uid(String? val) => _uid = val;

  bool hasUid() => _uid != null;

  // "friend" field.
  List<DocumentReference>? _friend;
  List<DocumentReference> get friend => _friend ?? const [];
  set friend(List<DocumentReference>? val) => _friend = val;

  void updateFriend(Function(List<DocumentReference>) updateFn) {
    updateFn(_friend ??= []);
  }

  bool hasFriend() => _friend != null;

  // "friendrequests" field.
  List<DocumentReference>? _friendrequests;
  List<DocumentReference> get friendrequests => _friendrequests ?? const [];
  set friendrequests(List<DocumentReference>? val) => _friendrequests = val;

  void updateFriendrequests(Function(List<DocumentReference>) updateFn) {
    updateFn(_friendrequests ??= []);
  }

  bool hasFriendrequests() => _friendrequests != null;

  // "calleddick" field.
  List<DocumentReference>? _calleddick;
  List<DocumentReference> get calleddick => _calleddick ?? const [];
  set calleddick(List<DocumentReference>? val) => _calleddick = val;

  void updateCalleddick(Function(List<DocumentReference>) updateFn) {
    updateFn(_calleddick ??= []);
  }

  bool hasCalleddick() => _calleddick != null;

  // "callingdick" field.
  List<DocumentReference>? _callingdick;
  List<DocumentReference> get callingdick => _callingdick ?? const [];
  set callingdick(List<DocumentReference>? val) => _callingdick = val;

  void updateCallingdick(Function(List<DocumentReference>) updateFn) {
    updateFn(_callingdick ??= []);
  }

  bool hasCallingdick() => _callingdick != null;

  // "photos" field.
  List<String>? _photos;
  List<String> get photos => _photos ?? const [];
  set photos(List<String>? val) => _photos = val;

  void updatePhotos(Function(List<String>) updateFn) {
    updateFn(_photos ??= []);
  }

  bool hasPhotos() => _photos != null;

  // "banner" field.
  String? _banner;
  String get banner => _banner ?? '';
  set banner(String? val) => _banner = val;

  bool hasBanner() => _banner != null;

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

  // "grouprequests" field.
  List<DocumentReference>? _grouprequests;
  List<DocumentReference> get grouprequests => _grouprequests ?? const [];
  set grouprequests(List<DocumentReference>? val) => _grouprequests = val;

  void updateGrouprequests(Function(List<DocumentReference>) updateFn) {
    updateFn(_grouprequests ??= []);
  }

  bool hasGrouprequests() => _grouprequests != null;

  // "skills" field.
  List<String>? _skills;
  List<String> get skills => _skills ?? const [];
  set skills(List<String>? val) => _skills = val;

  void updateSkills(Function(List<String>) updateFn) {
    updateFn(_skills ??= []);
  }

  bool hasSkills() => _skills != null;

  // "personreview" field.
  List<DocumentReference>? _personreview;
  List<DocumentReference> get personreview => _personreview ?? const [];
  set personreview(List<DocumentReference>? val) => _personreview = val;

  void updatePersonreview(Function(List<DocumentReference>) updateFn) {
    updateFn(_personreview ??= []);
  }

  bool hasPersonreview() => _personreview != null;

  // "interestskilllevel" field.
  List<DocumentReference>? _interestskilllevel;
  List<DocumentReference> get interestskilllevel =>
      _interestskilllevel ?? const [];
  set interestskilllevel(List<DocumentReference>? val) =>
      _interestskilllevel = val;

  void updateInterestskilllevel(Function(List<DocumentReference>) updateFn) {
    updateFn(_interestskilllevel ??= []);
  }

  bool hasInterestskilllevel() => _interestskilllevel != null;

  // "bday" field.
  DateTime? _bday;
  DateTime? get bday => _bday;
  set bday(DateTime? val) => _bday = val;

  bool hasBday() => _bday != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  set username(String? val) => _username = val;

  bool hasUsername() => _username != null;

  // "posts" field.
  List<DocumentReference>? _posts;
  List<DocumentReference> get posts => _posts ?? const [];
  set posts(List<DocumentReference>? val) => _posts = val;

  void updatePosts(Function(List<DocumentReference>) updateFn) {
    updateFn(_posts ??= []);
  }

  bool hasPosts() => _posts != null;

  // "blocked" field.
  List<DocumentReference>? _blocked;
  List<DocumentReference> get blocked => _blocked ?? const [];
  set blocked(List<DocumentReference>? val) => _blocked = val;

  void updateBlocked(Function(List<DocumentReference>) updateFn) {
    updateFn(_blocked ??= []);
  }

  bool hasBlocked() => _blocked != null;

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  set age(int? val) => _age = val;

  void incrementAge(int amount) => age = age + amount;

  bool hasAge() => _age != null;

  // "datinggoals" field.
  List<Datingoals>? _datinggoals;
  List<Datingoals> get datinggoals => _datinggoals ?? const [];
  set datinggoals(List<Datingoals>? val) => _datinggoals = val;

  void updateDatinggoals(Function(List<Datingoals>) updateFn) {
    updateFn(_datinggoals ??= []);
  }

  bool hasDatinggoals() => _datinggoals != null;

  // "bodytype" field.
  Body? _bodytype;
  Body? get bodytype => _bodytype;
  set bodytype(Body? val) => _bodytype = val;

  bool hasBodytype() => _bodytype != null;

  // "agerange" field.
  double? _agerange;
  double get agerange => _agerange ?? 0.0;
  set agerange(double? val) => _agerange = val;

  void incrementAgerange(double amount) => agerange = agerange + amount;

  bool hasAgerange() => _agerange != null;

  // "distance" field.
  int? _distance;
  int get distance => _distance ?? 0;
  set distance(int? val) => _distance = val;

  void incrementDistance(int amount) => distance = distance + amount;

  bool hasDistance() => _distance != null;

  // "matches" field.
  List<String>? _matches;
  List<String> get matches => _matches ?? const [];
  set matches(List<String>? val) => _matches = val;

  void updateMatches(Function(List<String>) updateFn) {
    updateFn(_matches ??= []);
  }

  bool hasMatches() => _matches != null;

  // "rejects" field.
  List<String>? _rejects;
  List<String> get rejects => _rejects ?? const [];
  set rejects(List<String>? val) => _rejects = val;

  void updateRejects(Function(List<String>) updateFn) {
    updateFn(_rejects ??= []);
  }

  bool hasRejects() => _rejects != null;

  // "desiredgender" field.
  Gender? _desiredgender;
  Gender? get desiredgender => _desiredgender;
  set desiredgender(Gender? val) => _desiredgender = val;

  bool hasDesiredgender() => _desiredgender != null;

  // "isdate" field.
  bool? _isdate;
  bool get isdate => _isdate ?? false;
  set isdate(bool? val) => _isdate = val;

  bool hasIsdate() => _isdate != null;

  // "gender" field.
  Gender? _gender;
  Gender? get gender => _gender;
  set gender(Gender? val) => _gender = val;

  bool hasGender() => _gender != null;

  // "yourbody" field.
  Body? _yourbody;
  Body? get yourbody => _yourbody;
  set yourbody(Body? val) => _yourbody = val;

  bool hasYourbody() => _yourbody != null;

  // "invite" field.
  List<DocumentReference>? _invite;
  List<DocumentReference> get invite => _invite ?? const [];
  set invite(List<DocumentReference>? val) => _invite = val;

  void updateInvite(Function(List<DocumentReference>) updateFn) {
    updateFn(_invite ??= []);
  }

  bool hasInvite() => _invite != null;

  // "linkedup" field.
  List<DocumentReference>? _linkedup;
  List<DocumentReference> get linkedup => _linkedup ?? const [];
  set linkedup(List<DocumentReference>? val) => _linkedup = val;

  void updateLinkedup(Function(List<DocumentReference>) updateFn) {
    updateFn(_linkedup ??= []);
  }

  bool hasLinkedup() => _linkedup != null;

  // "notification" field.
  List<DocumentReference>? _notification;
  List<DocumentReference> get notification => _notification ?? const [];
  set notification(List<DocumentReference>? val) => _notification = val;

  void updateNotification(Function(List<DocumentReference>) updateFn) {
    updateFn(_notification ??= []);
  }

  bool hasNotification() => _notification != null;

  // "agerangemax" field.
  double? _agerangemax;
  double get agerangemax => _agerangemax ?? 0.0;
  set agerangemax(double? val) => _agerangemax = val;

  void incrementAgerangemax(double amount) =>
      agerangemax = agerangemax + amount;

  bool hasAgerangemax() => _agerangemax != null;

  static UserStruct fromMap(Map<String, dynamic> data) => UserStruct(
        email: data['email'] as String?,
        displayName: data['display_name'] as String?,
        religious: data['religious'] is Religious
            ? data['religious']
            : deserializeEnum<Religious>(data['religious']),
        city: data['city'] as String?,
        bio: data['bio'] as String?,
        schooling: data['schooling'] is Schooling
            ? data['schooling']
            : deserializeEnum<Schooling>(data['schooling']),
        funny: data['funny'] is Funny
            ? data['funny']
            : deserializeEnum<Funny>(data['funny']),
        interests: getEnumList<Interests>(data['interests']),
        photoUrl: data['photo_url'] as String?,
        createdTime: data['created_time'] as DateTime?,
        phoneNumber: data['phone_number'] as String?,
        profession: data['profession'] as String?,
        politicalleanings: data['politicalleanings'] is Political
            ? data['politicalleanings']
            : deserializeEnum<Political>(data['politicalleanings']),
        partylevel: data['partylevel'] is PartyLevel
            ? data['partylevel']
            : deserializeEnum<PartyLevel>(data['partylevel']),
        music: getEnumList<Music>(data['music']),
        uid: data['uid'] as String?,
        friend: getDataList(data['friend']),
        friendrequests: getDataList(data['friendrequests']),
        calleddick: getDataList(data['calleddick']),
        callingdick: getDataList(data['callingdick']),
        photos: getDataList(data['photos']),
        banner: data['banner'] as String?,
        groups: getDataList(data['groups']),
        events: getDataList(data['events']),
        grouprequests: getDataList(data['grouprequests']),
        skills: getDataList(data['skills']),
        personreview: getDataList(data['personreview']),
        interestskilllevel: getDataList(data['interestskilllevel']),
        bday: data['bday'] as DateTime?,
        username: data['username'] as String?,
        posts: getDataList(data['posts']),
        blocked: getDataList(data['blocked']),
        age: castToType<int>(data['age']),
        datinggoals: getEnumList<Datingoals>(data['datinggoals']),
        bodytype: data['bodytype'] is Body
            ? data['bodytype']
            : deserializeEnum<Body>(data['bodytype']),
        agerange: castToType<double>(data['agerange']),
        distance: castToType<int>(data['distance']),
        matches: getDataList(data['matches']),
        rejects: getDataList(data['rejects']),
        desiredgender: data['desiredgender'] is Gender
            ? data['desiredgender']
            : deserializeEnum<Gender>(data['desiredgender']),
        isdate: data['isdate'] as bool?,
        gender: data['gender'] is Gender
            ? data['gender']
            : deserializeEnum<Gender>(data['gender']),
        yourbody: data['yourbody'] is Body
            ? data['yourbody']
            : deserializeEnum<Body>(data['yourbody']),
        invite: getDataList(data['invite']),
        linkedup: getDataList(data['linkedup']),
        notification: getDataList(data['notification']),
        agerangemax: castToType<double>(data['agerangemax']),
      );

  static UserStruct? maybeFromMap(dynamic data) =>
      data is Map ? UserStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'email': _email,
        'display_name': _displayName,
        'religious': _religious?.serialize(),
        'city': _city,
        'bio': _bio,
        'schooling': _schooling?.serialize(),
        'funny': _funny?.serialize(),
        'interests': _interests?.map((e) => e.serialize()).toList(),
        'photo_url': _photoUrl,
        'created_time': _createdTime,
        'phone_number': _phoneNumber,
        'profession': _profession,
        'politicalleanings': _politicalleanings?.serialize(),
        'partylevel': _partylevel?.serialize(),
        'music': _music?.map((e) => e.serialize()).toList(),
        'uid': _uid,
        'friend': _friend,
        'friendrequests': _friendrequests,
        'calleddick': _calleddick,
        'callingdick': _callingdick,
        'photos': _photos,
        'banner': _banner,
        'groups': _groups,
        'events': _events,
        'grouprequests': _grouprequests,
        'skills': _skills,
        'personreview': _personreview,
        'interestskilllevel': _interestskilllevel,
        'bday': _bday,
        'username': _username,
        'posts': _posts,
        'blocked': _blocked,
        'age': _age,
        'datinggoals': _datinggoals?.map((e) => e.serialize()).toList(),
        'bodytype': _bodytype?.serialize(),
        'agerange': _agerange,
        'distance': _distance,
        'matches': _matches,
        'rejects': _rejects,
        'desiredgender': _desiredgender?.serialize(),
        'isdate': _isdate,
        'gender': _gender?.serialize(),
        'yourbody': _yourbody?.serialize(),
        'invite': _invite,
        'linkedup': _linkedup,
        'notification': _notification,
        'agerangemax': _agerangemax,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'display_name': serializeParam(
          _displayName,
          ParamType.String,
        ),
        'religious': serializeParam(
          _religious,
          ParamType.Enum,
        ),
        'city': serializeParam(
          _city,
          ParamType.String,
        ),
        'bio': serializeParam(
          _bio,
          ParamType.String,
        ),
        'schooling': serializeParam(
          _schooling,
          ParamType.Enum,
        ),
        'funny': serializeParam(
          _funny,
          ParamType.Enum,
        ),
        'interests': serializeParam(
          _interests,
          ParamType.Enum,
          isList: true,
        ),
        'photo_url': serializeParam(
          _photoUrl,
          ParamType.String,
        ),
        'created_time': serializeParam(
          _createdTime,
          ParamType.DateTime,
        ),
        'phone_number': serializeParam(
          _phoneNumber,
          ParamType.String,
        ),
        'profession': serializeParam(
          _profession,
          ParamType.String,
        ),
        'politicalleanings': serializeParam(
          _politicalleanings,
          ParamType.Enum,
        ),
        'partylevel': serializeParam(
          _partylevel,
          ParamType.Enum,
        ),
        'music': serializeParam(
          _music,
          ParamType.Enum,
          isList: true,
        ),
        'uid': serializeParam(
          _uid,
          ParamType.String,
        ),
        'friend': serializeParam(
          _friend,
          ParamType.DocumentReference,
          isList: true,
        ),
        'friendrequests': serializeParam(
          _friendrequests,
          ParamType.DocumentReference,
          isList: true,
        ),
        'calleddick': serializeParam(
          _calleddick,
          ParamType.DocumentReference,
          isList: true,
        ),
        'callingdick': serializeParam(
          _callingdick,
          ParamType.DocumentReference,
          isList: true,
        ),
        'photos': serializeParam(
          _photos,
          ParamType.String,
          isList: true,
        ),
        'banner': serializeParam(
          _banner,
          ParamType.String,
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
        'grouprequests': serializeParam(
          _grouprequests,
          ParamType.DocumentReference,
          isList: true,
        ),
        'skills': serializeParam(
          _skills,
          ParamType.String,
          isList: true,
        ),
        'personreview': serializeParam(
          _personreview,
          ParamType.DocumentReference,
          isList: true,
        ),
        'interestskilllevel': serializeParam(
          _interestskilllevel,
          ParamType.DocumentReference,
          isList: true,
        ),
        'bday': serializeParam(
          _bday,
          ParamType.DateTime,
        ),
        'username': serializeParam(
          _username,
          ParamType.String,
        ),
        'posts': serializeParam(
          _posts,
          ParamType.DocumentReference,
          isList: true,
        ),
        'blocked': serializeParam(
          _blocked,
          ParamType.DocumentReference,
          isList: true,
        ),
        'age': serializeParam(
          _age,
          ParamType.int,
        ),
        'datinggoals': serializeParam(
          _datinggoals,
          ParamType.Enum,
          isList: true,
        ),
        'bodytype': serializeParam(
          _bodytype,
          ParamType.Enum,
        ),
        'agerange': serializeParam(
          _agerange,
          ParamType.double,
        ),
        'distance': serializeParam(
          _distance,
          ParamType.int,
        ),
        'matches': serializeParam(
          _matches,
          ParamType.String,
          isList: true,
        ),
        'rejects': serializeParam(
          _rejects,
          ParamType.String,
          isList: true,
        ),
        'desiredgender': serializeParam(
          _desiredgender,
          ParamType.Enum,
        ),
        'isdate': serializeParam(
          _isdate,
          ParamType.bool,
        ),
        'gender': serializeParam(
          _gender,
          ParamType.Enum,
        ),
        'yourbody': serializeParam(
          _yourbody,
          ParamType.Enum,
        ),
        'invite': serializeParam(
          _invite,
          ParamType.DocumentReference,
          isList: true,
        ),
        'linkedup': serializeParam(
          _linkedup,
          ParamType.DocumentReference,
          isList: true,
        ),
        'notification': serializeParam(
          _notification,
          ParamType.DocumentReference,
          isList: true,
        ),
        'agerangemax': serializeParam(
          _agerangemax,
          ParamType.double,
        ),
      }.withoutNulls;

  static UserStruct fromSerializableMap(Map<String, dynamic> data) =>
      UserStruct(
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        displayName: deserializeParam(
          data['display_name'],
          ParamType.String,
          false,
        ),
        religious: deserializeParam<Religious>(
          data['religious'],
          ParamType.Enum,
          false,
        ),
        city: deserializeParam(
          data['city'],
          ParamType.String,
          false,
        ),
        bio: deserializeParam(
          data['bio'],
          ParamType.String,
          false,
        ),
        schooling: deserializeParam<Schooling>(
          data['schooling'],
          ParamType.Enum,
          false,
        ),
        funny: deserializeParam<Funny>(
          data['funny'],
          ParamType.Enum,
          false,
        ),
        interests: deserializeParam<Interests>(
          data['interests'],
          ParamType.Enum,
          true,
        ),
        photoUrl: deserializeParam(
          data['photo_url'],
          ParamType.String,
          false,
        ),
        createdTime: deserializeParam(
          data['created_time'],
          ParamType.DateTime,
          false,
        ),
        phoneNumber: deserializeParam(
          data['phone_number'],
          ParamType.String,
          false,
        ),
        profession: deserializeParam(
          data['profession'],
          ParamType.String,
          false,
        ),
        politicalleanings: deserializeParam<Political>(
          data['politicalleanings'],
          ParamType.Enum,
          false,
        ),
        partylevel: deserializeParam<PartyLevel>(
          data['partylevel'],
          ParamType.Enum,
          false,
        ),
        music: deserializeParam<Music>(
          data['music'],
          ParamType.Enum,
          true,
        ),
        uid: deserializeParam(
          data['uid'],
          ParamType.String,
          false,
        ),
        friend: deserializeParam<DocumentReference>(
          data['friend'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        friendrequests: deserializeParam<DocumentReference>(
          data['friendrequests'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['friendrequests'],
        ),
        calleddick: deserializeParam<DocumentReference>(
          data['calleddick'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        callingdick: deserializeParam<DocumentReference>(
          data['callingdick'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        photos: deserializeParam<String>(
          data['photos'],
          ParamType.String,
          true,
        ),
        banner: deserializeParam(
          data['banner'],
          ParamType.String,
          false,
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
        grouprequests: deserializeParam<DocumentReference>(
          data['grouprequests'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['grouprequest'],
        ),
        skills: deserializeParam<String>(
          data['skills'],
          ParamType.String,
          true,
        ),
        personreview: deserializeParam<DocumentReference>(
          data['personreview'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['personreview'],
        ),
        interestskilllevel: deserializeParam<DocumentReference>(
          data['interestskilllevel'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['interestskilllevel'],
        ),
        bday: deserializeParam(
          data['bday'],
          ParamType.DateTime,
          false,
        ),
        username: deserializeParam(
          data['username'],
          ParamType.String,
          false,
        ),
        posts: deserializeParam<DocumentReference>(
          data['posts'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['posts'],
        ),
        blocked: deserializeParam<DocumentReference>(
          data['blocked'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        age: deserializeParam(
          data['age'],
          ParamType.int,
          false,
        ),
        datinggoals: deserializeParam<Datingoals>(
          data['datinggoals'],
          ParamType.Enum,
          true,
        ),
        bodytype: deserializeParam<Body>(
          data['bodytype'],
          ParamType.Enum,
          false,
        ),
        agerange: deserializeParam(
          data['agerange'],
          ParamType.double,
          false,
        ),
        distance: deserializeParam(
          data['distance'],
          ParamType.int,
          false,
        ),
        matches: deserializeParam<String>(
          data['matches'],
          ParamType.String,
          true,
        ),
        rejects: deserializeParam<String>(
          data['rejects'],
          ParamType.String,
          true,
        ),
        desiredgender: deserializeParam<Gender>(
          data['desiredgender'],
          ParamType.Enum,
          false,
        ),
        isdate: deserializeParam(
          data['isdate'],
          ParamType.bool,
          false,
        ),
        gender: deserializeParam<Gender>(
          data['gender'],
          ParamType.Enum,
          false,
        ),
        yourbody: deserializeParam<Body>(
          data['yourbody'],
          ParamType.Enum,
          false,
        ),
        invite: deserializeParam<DocumentReference>(
          data['invite'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['gameinvite'],
        ),
        linkedup: deserializeParam<DocumentReference>(
          data['linkedup'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['user'],
        ),
        notification: deserializeParam<DocumentReference>(
          data['notification'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['notification'],
        ),
        agerangemax: deserializeParam(
          data['agerangemax'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'UserStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is UserStruct &&
        email == other.email &&
        displayName == other.displayName &&
        religious == other.religious &&
        city == other.city &&
        bio == other.bio &&
        schooling == other.schooling &&
        funny == other.funny &&
        listEquality.equals(interests, other.interests) &&
        photoUrl == other.photoUrl &&
        createdTime == other.createdTime &&
        phoneNumber == other.phoneNumber &&
        profession == other.profession &&
        politicalleanings == other.politicalleanings &&
        partylevel == other.partylevel &&
        listEquality.equals(music, other.music) &&
        uid == other.uid &&
        listEquality.equals(friend, other.friend) &&
        listEquality.equals(friendrequests, other.friendrequests) &&
        listEquality.equals(calleddick, other.calleddick) &&
        listEquality.equals(callingdick, other.callingdick) &&
        listEquality.equals(photos, other.photos) &&
        banner == other.banner &&
        listEquality.equals(groups, other.groups) &&
        listEquality.equals(events, other.events) &&
        listEquality.equals(grouprequests, other.grouprequests) &&
        listEquality.equals(skills, other.skills) &&
        listEquality.equals(personreview, other.personreview) &&
        listEquality.equals(interestskilllevel, other.interestskilllevel) &&
        bday == other.bday &&
        username == other.username &&
        listEquality.equals(posts, other.posts) &&
        listEquality.equals(blocked, other.blocked) &&
        age == other.age &&
        listEquality.equals(datinggoals, other.datinggoals) &&
        bodytype == other.bodytype &&
        agerange == other.agerange &&
        distance == other.distance &&
        listEquality.equals(matches, other.matches) &&
        listEquality.equals(rejects, other.rejects) &&
        desiredgender == other.desiredgender &&
        isdate == other.isdate &&
        gender == other.gender &&
        yourbody == other.yourbody &&
        listEquality.equals(invite, other.invite) &&
        listEquality.equals(linkedup, other.linkedup) &&
        listEquality.equals(notification, other.notification) &&
        agerangemax == other.agerangemax;
  }

  @override
  int get hashCode => const ListEquality().hash([
        email,
        displayName,
        religious,
        city,
        bio,
        schooling,
        funny,
        interests,
        photoUrl,
        createdTime,
        phoneNumber,
        profession,
        politicalleanings,
        partylevel,
        music,
        uid,
        friend,
        friendrequests,
        calleddick,
        callingdick,
        photos,
        banner,
        groups,
        events,
        grouprequests,
        skills,
        personreview,
        interestskilllevel,
        bday,
        username,
        posts,
        blocked,
        age,
        datinggoals,
        bodytype,
        agerange,
        distance,
        matches,
        rejects,
        desiredgender,
        isdate,
        gender,
        yourbody,
        invite,
        linkedup,
        notification,
        agerangemax
      ]);
}

UserStruct createUserStruct({
  String? email,
  String? displayName,
  Religious? religious,
  String? city,
  String? bio,
  Schooling? schooling,
  Funny? funny,
  String? photoUrl,
  DateTime? createdTime,
  String? phoneNumber,
  String? profession,
  Political? politicalleanings,
  PartyLevel? partylevel,
  String? uid,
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
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UserStruct(
      email: email,
      displayName: displayName,
      religious: religious,
      city: city,
      bio: bio,
      schooling: schooling,
      funny: funny,
      photoUrl: photoUrl,
      createdTime: createdTime,
      phoneNumber: phoneNumber,
      profession: profession,
      politicalleanings: politicalleanings,
      partylevel: partylevel,
      uid: uid,
      banner: banner,
      bday: bday,
      username: username,
      age: age,
      bodytype: bodytype,
      agerange: agerange,
      distance: distance,
      desiredgender: desiredgender,
      isdate: isdate,
      gender: gender,
      yourbody: yourbody,
      agerangemax: agerangemax,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UserStruct? updateUserStruct(
  UserStruct? user, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    user
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUserStructData(
  Map<String, dynamic> firestoreData,
  UserStruct? user,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (user == null) {
    return;
  }
  if (user.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && user.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final userData = getUserFirestoreData(user, forFieldValue);
  final nestedData = userData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = user.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUserFirestoreData(
  UserStruct? user, [
  bool forFieldValue = false,
]) {
  if (user == null) {
    return {};
  }
  final firestoreData = mapToFirestore(user.toMap());

  // Add any Firestore field values
  mapToFirestore(user.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUserListFirestoreData(
  List<UserStruct>? users,
) =>
    users?.map((e) => getUserFirestoreData(e, true)).toList() ?? [];
