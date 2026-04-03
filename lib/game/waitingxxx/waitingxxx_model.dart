import '/backend/backend.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'waitingxxx_widget.dart' show WaitingxxxWidget;
import 'package:flutter/material.dart';

class WaitingxxxModel extends FlutterFlowModel<WaitingxxxWidget> {
  ///  State fields for stateful widgets in this page.

  LobbyRecord? containerPreviousSnapshot;
  // State field(s) for Column widget.
  ScrollController? columnController;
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
    menuModel.dispose();
  }
}
