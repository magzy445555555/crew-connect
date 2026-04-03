import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dropdown11_user_list_widget.dart' show Dropdown11UserListWidget;
import 'package:flutter/material.dart';

class Dropdown11UserListModel
    extends FlutterFlowModel<Dropdown11UserListWidget> {
  ///  Local state fields for this component.

  bool? show;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<UserRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
