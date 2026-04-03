import '/flutter_flow/flutter_flow_util.dart';
import 'userlistblocked_widget.dart' show UserlistblockedWidget;
import 'package:flutter/material.dart';

class UserlistblockedModel extends FlutterFlowModel<UserlistblockedWidget> {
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
