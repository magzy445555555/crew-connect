import '/flutter_flow/flutter_flow_util.dart';
import 'userlistcomp_widget.dart' show UserlistcompWidget;
import 'package:flutter/material.dart';

class UserlistcompModel extends FlutterFlowModel<UserlistcompWidget> {
  ///  Local state fields for this component.

  DocumentReference? user;

  List<DocumentReference> users = [];
  void addToUsers(DocumentReference item) => users.add(item);
  void removeFromUsers(DocumentReference item) => users.remove(item);
  void removeAtIndexFromUsers(int index) => users.removeAt(index);
  void insertAtIndexInUsers(int index, DocumentReference item) =>
      users.insert(index, item);
  void updateUsersAtIndex(int index, Function(DocumentReference) updateFn) =>
      users[index] = updateFn(users[index]);

  bool? swhow1;

  bool? sholw2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
