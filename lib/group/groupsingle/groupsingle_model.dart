import '/backend/backend.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'groupsingle_widget.dart' show GroupsingleWidget;
import 'package:flutter/material.dart';

class GroupsingleModel extends FlutterFlowModel<GroupsingleWidget> {
  ///  Local state fields for this page.

  bool? membershow;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  GrouprequestRecord? request;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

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
    tabBarController?.dispose();
    menuModel.dispose();
  }
}
