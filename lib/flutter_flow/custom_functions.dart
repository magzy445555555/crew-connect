import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/auth/firebase_auth/auth_util.dart';

List<int>? getrandomorder() {
  // create function to pick numbers 1, 2, 3, 4, 5 in random order for a total of 5 times where each number falls on the index once
  List<int> numbers = [1, 2, 3, 4, 5];
  List<int> result = [];

  for (int i = 0; i < 5; i++) {
    numbers.shuffle(); // Shuffle the list to get a random order
    result.addAll(numbers); // Add the shuffled numbers to the result
  }

  return result;
}

List<String>? findCommonInterests(
  List<Interests> userAInterests,
  List<Interests> userBInterests,
) {
  List<String> findCommonInterests(
    List<Interests> userAInterests,
    List<Interests> userBInterests,
  ) {
    final setA = userAInterests.toSet();
    final setB = userBInterests.toSet();
    final common = setA.intersection(setB);

    return common.map((Interests) => Interests.name).toList();
  }
}

List<DocumentReference> adduserstolist(
  DocumentReference user1,
  DocumentReference user2,
) {
  return [user1, user2];
}

List<String> combineLists(
  List<String> matches,
  List<String> rejects,
) {
  final List<String> newList = [];

  if (matches != null) {
    newList.addAll(matches);
  }

  if (rejects != null) {
    newList.addAll(rejects);
  }

  return newList;
}

List<DocumentReference> parseMatchedUsers(String agentResponse) {
  final regex = RegExp(r'MATCHED_USERS:\s*(\[.*?\])', dotAll: true);
  final match = regex.firstMatch(agentResponse);

  if (match == null) return <DocumentReference<Object?>>[];

  final String jsonString = match.group(1) ?? '[]';

  try {
    final List<dynamic> ids = jsonDecode(jsonString);
    return ids
        .map<DocumentReference<Object?>>((id) =>
            FirebaseFirestore.instance.collection('user').doc(id.toString()))
        .toList();
  } catch (e) {
    return <DocumentReference<Object?>>[];
  }
}

List<DocumentReference>? findCommonGroups(
  List<DocumentReference>? user1Groups,
  List<DocumentReference>? user2Groups,
) {
  if (user1Groups == null || user2Groups == null) return null;

  final pathsB = user2Groups.map((ref) => ref.path).toSet();

  return user1Groups.where((ref) => pathsB.contains(ref.path)).toList();
}
