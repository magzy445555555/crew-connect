import '/components/dropdown11_user_list_widget.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'groupsmember_widget.dart' show GroupsmemberWidget;
import 'package:flutter/material.dart';

class GroupsmemberModel extends FlutterFlowModel<GroupsmemberWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> groups = [];
  void addToGroups(DocumentReference item) => groups.add(item);
  void removeFromGroups(DocumentReference item) => groups.remove(item);
  void removeAtIndexFromGroups(int index) => groups.removeAt(index);
  void insertAtIndexInGroups(int index, DocumentReference item) =>
      groups.insert(index, item);
  void updateGroupsAtIndex(int index, Function(DocumentReference) updateFn) =>
      groups[index] = updateFn(groups[index]);

  bool? show;

  List<DocumentReference> members = [];
  void addToMembers(DocumentReference item) => members.add(item);
  void removeFromMembers(DocumentReference item) => members.remove(item);
  void removeAtIndexFromMembers(int index) => members.removeAt(index);
  void insertAtIndexInMembers(int index, DocumentReference item) =>
      members.insert(index, item);
  void updateMembersAtIndex(int index, Function(DocumentReference) updateFn) =>
      members[index] = updateFn(members[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  // Model for Dropdown11UserList component.
  late Dropdown11UserListModel dropdown11UserListModel;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    dropdown11UserListModel =
        createModel(context, () => Dropdown11UserListModel());
    columnController2 = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    dropdown11UserListModel.dispose();
    columnController2?.dispose();
    menuModel.dispose();
  }
}
