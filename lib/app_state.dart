import 'package:flutter/material.dart';
import 'flutter_flow/request_manager.dart';
import '/backend/backend.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  bool _popup = false;
  bool get popup => _popup;
  set popup(bool value) {
    _popup = value;
  }

  List<DocumentReference> _matchedUsers = [];
  List<DocumentReference> get matchedUsers => _matchedUsers;
  set matchedUsers(List<DocumentReference> value) {
    _matchedUsers = value;
  }

  void addToMatchedUsers(DocumentReference value) {
    matchedUsers.add(value);
  }

  void removeFromMatchedUsers(DocumentReference value) {
    matchedUsers.remove(value);
  }

  void removeAtIndexFromMatchedUsers(int index) {
    matchedUsers.removeAt(index);
  }

  void updateMatchedUsersAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    matchedUsers[index] = updateFn(_matchedUsers[index]);
  }

  void insertAtIndexInMatchedUsers(int index, DocumentReference value) {
    matchedUsers.insert(index, value);
  }

  String _xxxcard = '';
  String get xxxcard => _xxxcard;
  set xxxcard(String value) {
    _xxxcard = value;
  }

  final _userDocQueryManager = FutureRequestManager<UserRecord>();
  Future<UserRecord> userDocQuery({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<UserRecord> Function() requestFn,
  }) =>
      _userDocQueryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearUserDocQueryCache() => _userDocQueryManager.clear();
  void clearUserDocQueryCacheKey(String? uniqueKey) =>
      _userDocQueryManager.clearRequest(uniqueKey);
}
