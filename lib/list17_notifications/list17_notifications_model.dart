import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'list17_notifications_widget.dart' show List17NotificationsWidget;
import 'package:flutter/material.dart';

class List17NotificationsModel
    extends FlutterFlowModel<List17NotificationsWidget> {
  ///  Local state fields for this page.

  bool? frndreq;

  bool? invite;

  bool? newmessage;

  bool? datematch;

  ///  State fields for stateful widgets in this page.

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
