import '/backend/backend.dart';
import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'waiting_widget.dart' show WaitingWidget;
import 'package:flutter/material.dart';

class WaitingModel extends FlutterFlowModel<WaitingWidget> {
  ///  Local state fields for this page.

  bool? show;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController1;
  LobbyRecord? containerPreviousSnapshot;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  GameinviteRecord? invite;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  NotificationRecord? notey;
  // Stores action output result for [Backend Call - Create Document] action in Icon widget.
  GameinviteRecord? docs1;
  // Stores action output result for [Backend Call - Create Document] action in Icon widget.
  NotificationRecord? notey1;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    menuModel.dispose();
  }
}
