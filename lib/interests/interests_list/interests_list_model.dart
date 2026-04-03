import '/flutter_flow/flutter_flow_util.dart';
import 'interests_list_widget.dart' show InterestsListWidget;
import 'package:flutter/material.dart';

class InterestsListModel extends FlutterFlowModel<InterestsListWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Column widget.
  ScrollController? columnController;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
  }
}
