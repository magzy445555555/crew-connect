import '/backend/backend.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'groupspage_widget.dart' show GroupspageWidget;
import 'package:flutter/material.dart';

class GroupspageModel extends FlutterFlowModel<GroupspageWidget> {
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

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<GroupRecord> simpleSearchResults = [];
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    menuModel.dispose();
  }
}
