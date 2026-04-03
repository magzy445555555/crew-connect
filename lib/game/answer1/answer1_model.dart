import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'answer1_widget.dart' show Answer1Widget;
import 'package:flutter/material.dart';

class Answer1Model extends FlutterFlowModel<Answer1Widget> {
  ///  State fields for stateful widgets in this page.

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
