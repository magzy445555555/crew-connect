import 'package:collection/collection.dart';

enum MessageStatus {
  sent,
  delivered,
  read,
}

enum Interests {
  Writing,
  Cooking,
  Video_Games,
  Photography,
  Painting,
  Gardening,
  Dancing,
  Mechanics,
  Woodworking,
  Hiking,
  Travelling,
  Hunting,
  Camping,
  Music,
  Astrology,
  Offroading,
  Board_Games,
  Antiquing,
  Thrifting,
  Crafting,
  Fishing,
  Kareoke,
  Magic,
  Sports,
  Engineering,
  Snowboarding,
  Concerts,
  Festivals,
  Foodie,
  Shopping,
  Weightlifting,
  Movies,
  Surfing,
  Arts,
  Watersports,
  MatrialArts,
  Rec_Teams,
  Archery,
  Cosplaying,
  Plays,
  Trading,
  Distiliing,
  Firearms,
  Pool,
  Rock_Climbing,
  Renovations,
  Rodeo,
  Comedy,
  Live_streaming,
  Game_Design,
  Stand_up,
  Theater,
  Acting,
  Screenwriting,
  Character_Design,
  Peotry,
  Songwriting,
  Signing,
  Video_editing,
  Glassblowing,
  Blacksmithing,
  homesteading,
  survivalist,
  Volunteering,
  Hockey,
  Baseball,
  Basketball,
  Football,
  Rugby,
  Soccer,
  Badminton,
  Cricket,
  Volleyball,
  Tennis,
  Track,
  Swimming,
  Running,
  Lacrosse,
  Boxing,
  Golf,
  Softball,
  Pickelball,
  Skateboarding,
  WebDev,
  Programmer,
  Robotics,
  Appdev,
  Aiart,
  VRGaming,
  Hacking,
  Audioprogramming,
  Gadgets,
  Stereos,
  Electrical,
  Troubleshooting,
  Socialmedia,
  Gaming,
  Computernerds,
  Coding,
  Yoga,
  Pilates,
  Jogging,
  Physiotherapy,
  Meditation,
  Journaling,
  Visualization,
  Frequencies,
  Motivation,
  Reflection,
  Massage,
  Chiropractic,
  Coldplunges,
  Nutrition,
  Herbal,
  Suppliments,
  Self_care,
  Addiction,
  Reiki,
  Support,
  Manifestation,
  drawing,
  cars,
  jokes,
  conspiracytheories,
  dating,
  partying,
  drinking,
  gettinghigh,
  tarotcards,
  military,
  gemstones,
  crib,
  bowling,
  poker,
  work,
  welding,
  politics,
  parody,
  tattoos,
}

enum Political {
  Conservative,
  Liberal,
  None,
}

enum Schooling {
  High_School,
  University,
  Trade_School,
  None,
}

enum Religious {
  Yes,
  No,
  Spirtiual,
}

enum PartyLevel {
  Sober,
  Occasional,
  WeekendWarrior,
  TigerBlood,
}

enum Funny {
  Slapstick,
  Dirty,
  Offside,
  Offensive,
}

enum Music {
  Country,
  Rock,
  Metal,
  Pop,
  Classical,
  EDM,
  Jazz,
  House,
  Rap,
  Arabic,
  dj,
  live,
}

enum Registration {
  free,
  referal,
  Approval,
}

enum Skill {
  curious,
  beginner,
  intermediate,
  experienced,
  master,
}

enum Gametype {
  LaughLines,
  StoryLines,
  BurnLines,
  AfterDark,
}

enum Dateinterest {
  male,
  female,
  both,
}

enum Body {
  athletic,
  slim,
  curvy,
  average,
}

enum Datingoals {
  casual,
  friendship,
  dating,
  serious,
  hookups,
}

enum Gender {
  male,
  female,
}

enum Role {
  user,
  assistant,
}

enum Swaps {
  painting,
  mechanics,
  concrete,
  flooring,
  woodworking,
  landscaping,
  childcare,
  tutoring,
  movinghelp,
  bookkeeping,
  fitnesstraining,
  sewing,
  drywalling,
  roofing,
  decking,
  fences,
  pressurewashing,
  carpentry,
  plumbing,
  electrical,
  welding,
  solarpanels,
  snowremoval,
  webdesign,
  photography,
  petsitting,
  junkremoval,
  insulating,
  framing,
  accounting,
  upholstery,
  cooking,
  musiclessons,
  treeremoval,
  renovations,
  massage,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (MessageStatus):
      return MessageStatus.values.deserialize(value) as T?;
    case (Interests):
      return Interests.values.deserialize(value) as T?;
    case (Political):
      return Political.values.deserialize(value) as T?;
    case (Schooling):
      return Schooling.values.deserialize(value) as T?;
    case (Religious):
      return Religious.values.deserialize(value) as T?;
    case (PartyLevel):
      return PartyLevel.values.deserialize(value) as T?;
    case (Funny):
      return Funny.values.deserialize(value) as T?;
    case (Music):
      return Music.values.deserialize(value) as T?;
    case (Registration):
      return Registration.values.deserialize(value) as T?;
    case (Skill):
      return Skill.values.deserialize(value) as T?;
    case (Gametype):
      return Gametype.values.deserialize(value) as T?;
    case (Dateinterest):
      return Dateinterest.values.deserialize(value) as T?;
    case (Body):
      return Body.values.deserialize(value) as T?;
    case (Datingoals):
      return Datingoals.values.deserialize(value) as T?;
    case (Gender):
      return Gender.values.deserialize(value) as T?;
    case (Role):
      return Role.values.deserialize(value) as T?;
    case (Swaps):
      return Swaps.values.deserialize(value) as T?;
    default:
      return null;
  }
}
